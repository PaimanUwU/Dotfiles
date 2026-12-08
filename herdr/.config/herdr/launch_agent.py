import sys
import json
import subprocess

def run_cmd(cmd):
    res = subprocess.run(cmd, capture_output=True, text=True)
    return res.stdout.strip()

def main():
    cwd = sys.argv[1] if len(sys.argv) > 1 else "~"
    
    # Just create a new tab in the current workspace
    tab_out = run_cmd(["herdr", "tab", "create", "--cwd", cwd, "--label", "opencode", "--focus"])
    try:
        tab_data = json.loads(tab_out)
        pane_id = tab_data.get("result", {}).get("root_pane", {}).get("pane_id")
        if pane_id:
            subprocess.run(["herdr", "pane", "run", pane_id, "opencode"])
    except Exception as e:
        print("Error creating tab:", e)

if __name__ == "__main__":
    main()
