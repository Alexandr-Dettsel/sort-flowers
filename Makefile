PREF_SRC = ./sources/
PREF_OBJ = ./objects/
PYTHON = ./.venv/Scripts/python.exe

SRCS    := $(wildcard $(PREF_SRC)*.cpp)
OBJS    := $(patsubst $(PREF_SRC)%.cpp, $(PREF_OBJ)%.o, $(SRCS))

TARGET := FirstLab.exe

all: $(TARGET)

$(TARGET) : $(OBJS)
	g++ $(OBJS) -o $(TARGET)

$(PREF_OBJ)%.o : $(PREF_SRC)%.cpp
	@if not exist "$(PREF_OBJ)" mkdir "$(PREF_OBJ)"
	g++ -c $< -o $@

generate-datasets :
	$(PYTHON) ./utilities/genDatasets.py

graphs :
	$(PYTHON) ./utilities/genGraphs.py

report :
	@if exist ".\\*.pdf" (echo PDF report already exists) else (echo PDF report is missing & exit /B 1)

run : all
	.\\$(TARGET)

clean :
	@if exist ".\\$(TARGET)" del /Q ".\\$(TARGET)"
	@if exist ".\\objects\\*.o" del /Q ".\\objects\\*.o"

clean-all : clean
	@if exist ".\\datasets\\*.csv" del /Q ".\\datasets\\*.csv"
	@if exist ".\\sorted_data\\*.txt" del /Q ".\\sorted_data\\*.txt"
	@if exist ".\\info_time.txt" del /Q ".\\info_time.txt"

full : clean-all generate-datasets all run graphs report

