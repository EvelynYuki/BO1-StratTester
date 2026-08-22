import os
import subprocess
import shutil
import zipfile

CWD = os.path.dirname(os.path.abspath(__file__))
LOCALAPPDATA = os.environ.get("LOCALAPPDATA") or ""
ZONE_SOURCE_DIR = os.path.abspath(os.path.join(CWD, "..", "..", "zone_source"))

GSC_TOOL = os.path.join(CWD, "gsc-tool.exe")
PARSED_DIR = os.path.join(CWD, "parsed", "iw5")

MODS_DIR = os.path.join(CWD, "..", "mods")
MOD_IWD_PATH = os.path.join(CWD, "mod.iwd")
MOD_FF_PATH = os.path.join(CWD, "..", "..", "zone", "English", "mod.ff")

PLUTO_MOD_FOLDER = os.path.join(LOCALAPPDATA, "Plutonium", "storage", "t5", "mods", "Strat Tester")

# moves to the mods folder automatically, since we're still kinda using mod tools for this
def move_to_pluto():
    mod_folder = PLUTO_MOD_FOLDER
    os.makedirs(mod_folder, exist_ok=True)
    
    shutil.move(MOD_IWD_PATH, os.path.join(mod_folder, "mod.iwd"))
    shutil.move(MOD_FF_PATH, os.path.join(mod_folder, "mod.ff"))
    shutil.copyfile(os.path.join(CWD, "mod.json"), os.path.join(mod_folder, "mod.json")) # don't move this as its needed for each compile

# runs the launcher command for linking the menu files and localized strings
def link_fastfile():
    mod_csv_path = os.path.join("mod.csv")
    shutil.copy2(mod_csv_path, ZONE_SOURCE_DIR)

    bin_dir = os.path.abspath(os.path.join(CWD, "..", "..", "bin"))
    launcher = os.path.join(bin_dir, "launcher_ldr.exe")

    command = [
        launcher, "linker_pc.dll", "linker_pc",
        "-nopause",
        "-language", "english",
        "-moddir", "BO1-StratTester",
        "mod"
    ]

    subprocess.run(command, cwd=bin_dir, check=True)

# this is where the scripts and certain str files live at
def create_mod_iwd(mappings):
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

# gsc-tool comes with a pre-processor that allows for #define and #ifdef usage in the mod
def preprocess_scripts():
    if os.path.exists(PARSED_DIR):
        shutil.rmtree(PARSED_DIR)

    command = [
        GSC_TOOL,
        "-m", "parse",
        "-g", "iw5",
        "-s", "pc",
        "scripts"
    ]

    subprocess.run(command, cwd=CWD, check=True)

def main():
    preprocess_scripts()

    create_mod_iwd([
        "localizedstrings\\en_code_post_gfx.str",
        ("parsed\\iw5\\sp", "scripts\\sp")
    ])

    link_fastfile()
    move_to_pluto()

if __name__ == "__main__":
    main()
