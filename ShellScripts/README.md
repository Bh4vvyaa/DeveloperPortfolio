# Q2 - Bash scripts

The scripts in this folder are written for Linux Bash. Before evaluation, run both scripts in Linux, save actual output in `sysinfo_output.txt`, and capture the backup success message as `Screenshots/backup_demo.png`. The header uses `STUDENT_NAME` and `STUDENT_ROLL` environment variables; set them locally rather than hard-coding private details in a public script.

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
STUDENT_NAME='Your chosen display name' STUDENT_ROLL='Your roll number' ./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh Linux
```
