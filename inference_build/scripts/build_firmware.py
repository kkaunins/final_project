# Builds the Vitis platform (from inference.xsa) and the inference app without the GUI.
#   vitis -s scripts/build_firmware.py          (from inference_build)
# Workspace: inference_build/vitis_ws. Result: vitis_ws/inference_app/build/inference_app.elf
# (The GUI way works the same: platform from inference.xsa, app from the Hello World template,
#  replace helloworld.c by firmware/inference_main.c + the three generated headers.)
import os
import shutil
import stat

import vitis

IB = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
WS = os.path.join(IB, "vitis_ws")
XSA = os.path.join(IB, "inference.xsa")
FW = os.path.join(IB, "firmware")

def _force(func, path, _exc):               # some generated files are read-only
    os.chmod(path, stat.S_IWRITE)
    func(path)


if os.path.isdir(WS):
    try:
        shutil.rmtree(WS, onerror=_force)   # generated workspace, rebuilt from scratch every time
    except PermissionError as e:
        raise SystemExit(f"vitis_ws is locked ({e}). Close the Vitis IDE on this workspace, or end the "
                         "leftover 'java ... RigelApp' process in Task Manager, then run again.")
os.makedirs(WS)

client = vitis.create_client()
client.set_workspace(path=WS)

pfm = client.create_platform_component(name="inference_pfm", hw_design=XSA, os="standalone",
                                       cpu="ps7_cortexa9_0", domain_name="standalone_ps7_cortexa9_0")
pfm.build()
xpfm = os.path.join(WS, "inference_pfm", "export", "inference_pfm", "inference_pfm.xpfm")

app = client.create_app_component(name="inference_app", platform=xpfm,
                                  domain="standalone_ps7_cortexa9_0", template="hello_world")
app.import_files(from_loc=FW, files=["model_params.h", "cnn_weights_fw.h", "snn_weights_fw.h"], dest_dir_in_cmp="src")
# the template's helloworld.c (already in the app's source list) gets the content of inference_main.c
shutil.copyfile(os.path.join(FW, "inference_main.c"), os.path.join(WS, "inference_app", "src", "helloworld.c"))
app.build()
elf = os.path.join(WS, "inference_app", "build", "inference_app.elf")
if not os.path.exists(elf):
    raise SystemExit("FIRMWARE BUILD FAILED: no " + elf)
print("FIRMWARE BUILD DONE")
vitis.dispose()
