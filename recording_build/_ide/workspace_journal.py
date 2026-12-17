# 2026-12-16T21:56:49.702369300
import vitis

client = vitis.create_client()
client.set_workspace(path="recording_build")

comp = client.get_component(name="filters_mux")
status = comp.import_files(from_loc="$COMPONENT_LOCATION/..", files=["record_fixed.xsa"], dest_dir_in_cmp = "hw", is_skip_copy_sources = False)

platform = client.get_component(name="filters_mux")
status = platform.build()

status = platform.build()

comp = client.get_component(name="palle_pisello")
status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

client.delete_component(name="palle_pisello")

client.delete_component(name="filters_mux")

client.delete_component(name="componentName")

platform = client.create_platform_component(name = "I_hateVitis",hw_design = "$COMPONENT_LOCATION/../record_fixed.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0",compiler = "gcc")

platform = client.get_component(name="I_hateVitis")
status = platform.build()

comp = client.create_app_component(name="record_plz",platform = "$COMPONENT_LOCATION/../I_hateVitis/export/I_hateVitis/I_hateVitis.xpfm",domain = "standalone_ps7_cortexa9_0",template = "hello_world")

status = platform.build()

comp = client.get_component(name="record_plz")
comp.build()

status = platform.build()

comp.build()

vitis.dispose()

