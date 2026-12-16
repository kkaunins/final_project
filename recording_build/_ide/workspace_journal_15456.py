# 2026-12-16T16:20:16.426883400
import vitis

client = vitis.create_client()
client.set_workspace(path="recording_build")

vitis.dispose()

