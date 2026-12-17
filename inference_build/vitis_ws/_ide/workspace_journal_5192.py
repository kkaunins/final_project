# 2026-12-17T13:35:38.960537200
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis_ws")

platform = client.create_platform_component(name = "inference_pfm",hw_design = "$COMPONENT_LOCATION/../../inference.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0")

platform = client.get_component(name="inference_pfm")
status = platform.build()

comp = client.create_app_component(name="inference_app",platform = "$COMPONENT_LOCATION/../inference_pfm/export/inference_pfm/inference_pfm.xpfm",domain = "standalone_ps7_cortexa9_0",template = "hello_world")

comp = client.get_component(name="inference_app")
status = comp.import_files(from_loc="$COMPONENT_LOCATION/../../firmware", files=["model_params.h", "cnn_weights_fw.h", "snn_weights_fw.h"], dest_dir_in_cmp = "src", is_skip_copy_sources = False)

comp = client.get_component(name="inference_app")
comp.build()

vitis.dispose()

