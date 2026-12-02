TARGET = JojoFighter
OBJS = main.o

CFLAGS = -O2 -G0 -Wall
CXXFLAGS = $(CFLAGS) -fno-exceptions -fno-rtti
ASFLAGS = $(CFLAGS)

LIBS = -lpng -lz -lpspgum -lpspgu -lm

EXTRA_TARGETS = EBOOT.PBP
PSP_EBOOT_TITLE = Jojo Fighter

PSPSDK = $(shell psp-config --pspsdk-path)
include $(PSPSDK)/lib/build.mak

# ---------------------------------------------------------------------------
# make dist: build EBOOT.PBP and stage it together with every model and
# animation the game reads (see the OBJ and JFA sections of main.c), so one
# folder is a complete, runnable PSP build. Copy build/JojoFighter/ to
# ms0:/PSP/GAME/JojoFighter/ on the Memory Stick.
# ---------------------------------------------------------------------------
GAME_DATA = model0.obj model0.png model1.obj model1.png model2.obj model2.png \
            $(wildcard model*_*.jfa)
DIST_DIR  = build/JojoFighter

dist: EBOOT.PBP
	@rm -rf $(DIST_DIR)
	@mkdir -p $(DIST_DIR)
	@cp EBOOT.PBP $(GAME_DATA) $(DIST_DIR)/
	@echo "dist: $(DIST_DIR)/ ready (EBOOT.PBP + models + animations)"

.PHONY: dist
