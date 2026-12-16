# 2026-12-16T17:50:25.771235600
import vitis

client = vitis.create_client()
client.set_workspace(path="recording_build")

platform = client.create_platform_component(name = "muxed_filt",hw_design = "$COMPONENT_LOCATION/../muxed_filters.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0",compiler = "gcc")

platform = client.get_component(name="muxed_filt")
status = platform.build()

comp = client.create_app_component(name="mux_f_to_pay_respect",platform = "$COMPONENT_LOCATION/../muxed_filt/export/muxed_filt/muxed_filt.xpfm",domain = "standalone_ps7_cortexa9_0",template = "hello_world")

status = platform.build()

comp = client.get_component(name="mux_f_to_pay_respect")
comp.build()

status = platform.build()

comp.build()

client.delete_component(name="mux_f_to_pay_respect")

client.delete_component(name="muxed_filt")

client.delete_component(name="componentName")

platform = client.create_platform_component(name = "filters_mux",hw_design = "$COMPONENT_LOCATION/../muxes.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0",compiler = "gcc")

platform = client.get_component(name="filters_mux")
status = platform.build()

comp = client.create_app_component(name="palle_pisello",platform = "$COMPONENT_LOCATION/../filters_mux/export/filters_mux/filters_mux.xpfm",domain = "standalone_ps7_cortexa9_0",template = "hello_world")

status = platform.build()

comp = client.get_component(name="palle_pisello")
comp.build()

vitis.dispose()

