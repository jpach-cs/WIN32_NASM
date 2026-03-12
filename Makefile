# --- Konfiguracja ---
# Jeśli masz make w PATH, wystarczy samo "make", jeśli nie, podaj pełną ścieżkę
NASM     = "c:\program files\nasm\nasm.exe"
# Podaj tutaj pełną ścieżkę do swojego lld-link.exe
LINK     = lib/lld-link.exe

OBJ_DIR  = build32
SRC_DIR  = src
LIBS     = lib\msvcrt.lib lib\kernel32.lib

# Flagi
# -g -F cv8 dla NASM daje PDB dla lld-link
NASM_FLAGS = -f win32 -g -F cv8
LINK_FLAGS = /SUBSYSTEM:CONSOLE /ENTRY:main /NODEFAULTLIB /DYNAMICBASE:NO /DEBUG /PDB:$(OBJ_DIR)\main.pdb

# --- Reguły budowania ---
all: main.exe

main.exe: $(OBJ_DIR)\main.obj
	".\$(LINK)" $(OBJ_DIR)\main.obj $(LIBS) $(LINK_FLAGS) /OUT:"$(OBJ_DIR)\main.exe"

$(OBJ_DIR)\main.obj: $(SRC_DIR)\main.asm | $(OBJ_DIR)
	$(NASM) $(NASM_FLAGS) $(SRC_DIR)\main.asm -o $(OBJ_DIR)\main.obj

$(OBJ_DIR):
	mkdir $(OBJ_DIR)

clean:
	del /q $(OBJ_DIR)\*.* main.exe