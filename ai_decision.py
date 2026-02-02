import sys
import subprocess

predicted_load = int(sys.argv[1])

with open("terraform.tfvars", "w") as f:
    f.write(f"desired_capacity = {predicted_load}")

subprocess.run(["terraform", "apply", "-auto-approve"])


