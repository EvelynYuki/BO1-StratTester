import os
import subprocess
import shutil
import urllib.request
import zipfile

CWD = os.path.dirname(os.path.abspath(__file__))
LOCALAPPDATA = os.environ.get("LOCALAPPDATA") or ""

MOD_DIR = os.path.join(CWD, "mod")
PARSED_DIR = os.path.join(CWD, MOD_DIR, "parsed", "iw5")

OAT_PATH = os.path.join(CWD, "tools", "oat")
GSC_TOOL_PATH = os.path.join(CWD, "tools", "gsc-tool")

ZONE_OUT_DIR = os.path.join(MOD_DIR, "zone_out")
ZONE_SOURCE_DIR = os.path.join(MOD_DIR, "zone_source")

MOD_IWD_PATH = os.path.join(CWD, ZONE_OUT_DIR, "mod.iwd")
PLUTO_MOD_FOLDER = os.path.join(LOCALAPPDATA, "Plutonium-oldstable", "storage", "t5", "mods", "Strat Tester")

def download_oat():
    print("OAT install not detected, downloading it.")
    os.makedirs(OAT_PATH, exist_ok=True)
    
    # sticking with a set version because newer ones might introduce build problems later
    url = "https://github.com/Zi0MIX/OpenAssetTools/releases/download/v0.35.0-fork.3/oat-windows.zip"
    zip_path = os.path.join(OAT_PATH, "oat.zip")    
    urllib.request.urlretrieve(url, zip_path)
    
    # we have to extract it now
    print("OAT downloaded, extracting.")
    with zipfile.ZipFile(zip_path, "r") as zip_ref:
        zip_ref.extractall(OAT_PATH)

    # remove the remaining zip file
    os.remove(zip_path)

def download_gsc_tool():
    print("gsc-tool install not detected, downloading it.")
    os.makedirs(GSC_TOOL_PATH, exist_ok=True)
    
    # sticking with a set version because newer ones might introduce build problems later
    url = "https://github.com/xensik/gsc-tool/releases/download/1.6.2/windows-x64-release.zip"
    zip_path = os.path.join(GSC_TOOL_PATH, "gsc-tool.zip")    
    urllib.request.urlretrieve(url, zip_path)
    
    # we have to extract it now
    print("gsc-tool downloaded, extracting.")
    with zipfile.ZipFile(zip_path, "r") as zip_ref:
        zip_ref.extractall(GSC_TOOL_PATH)

    # remove the remaining zip file
    os.remove(zip_path)

# moves to the mods folder automatically, since we're still kinda using mod tools for this
def move_to_pluto():
    mod_folder = PLUTO_MOD_FOLDER
    os.makedirs(mod_folder, exist_ok=True)
    
    shutil.move(os.path.join(ZONE_OUT_DIR, "mod.iwd"), os.path.join(mod_folder, "mod.iwd"))
    shutil.move(os.path.join(ZONE_OUT_DIR, "mod.ff"), os.path.join(mod_folder, "mod.ff"))
    shutil.copyfile(os.path.join(ZONE_OUT_DIR, "mod.json"), os.path.join(mod_folder, "mod.json")) # don't move this as its needed for each compile

# this is where the scripts live at
def create_mod_iwd(mappings):
    os.makedirs(ZONE_OUT_DIR, exist_ok=True)

    with zipfile.ZipFile(MOD_IWD_PATH, "w", zipfile.ZIP_DEFLATED) as zipf:
        for entry in mappings:
            # single files
            if isinstance(entry, str):
                if os.path.isfile(entry):
                    zipf.write(entry, arcname=entry)
                    print(f"Added {entry}")
                    continue

                for root, _, files in os.walk(entry):
                    for file in files:
                        full_path = os.path.join(root, file)
                        arc = os.path.relpath(full_path, ".")
                        zipf.write(full_path, arcname=arc)
                        print(f"Added {arc}")
                continue

            # map of folders
            if isinstance(entry, (list, tuple)) and len(entry) == 2:
                src, inner = entry

                for root, _, files in os.walk(src):
                    for file in files:
                        full_path = os.path.join(root, file)
                        rel = os.path.relpath(full_path, src)
                        arc = os.path.join(inner, rel)

                        zipf.write(full_path, arcname=arc)
                        print(f"Added folder {arc}")
                continue

            print(f"Invalid folder: {entry}")

    print("Created mod.iwd")

# linking with oat now yay
def link_fastfile():
    oat_command = [
        f"{OAT_PATH}\\Linker.exe",
        "--base-folder",                MOD_DIR,
        "--add-asset-search-path",      MOD_DIR,
        "--add-asset-search-path",      f"{CWD}\\stock-menus\\raw",
        "--add-source-search-path",     ZONE_SOURCE_DIR,
        "--output-folder",              ZONE_OUT_DIR,
        "mod"
    ]
    
    subprocess.run(oat_command, cwd=CWD, universal_newlines=True, check=True)
    
# gsc-tool comes with a pre-processor that allows for #define and #ifdef usage in the mod
def preprocess_scripts():
    if os.path.exists(PARSED_DIR):
        shutil.rmtree(PARSED_DIR)

    command = [
        f"{GSC_TOOL_PATH}\\gsc-tool.exe",
        "-m", "parse",
        "-g", "iw5",
        "-s", "pc",
        f"{MOD_DIR}\\scripts"
    ]

    subprocess.run(command, cwd=CWD, check=True)

def main():
    print("")
    os.chdir(CWD)

    if not os.path.exists(OAT_PATH):
        download_oat()
        print("Done.")

    if not os.path.exists(GSC_TOOL_PATH):
        download_gsc_tool()
        print("Done.")

    preprocess_scripts()

    create_mod_iwd([
        ("parsed\\iw5\\sp", "scripts\\sp")
    ])

    link_fastfile()
    move_to_pluto()

if __name__ == "__main__":
    main()
