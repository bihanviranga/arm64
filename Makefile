LD = ld
AS = as

TARGET = hello
SOURCE = $(TARGET).s
OBJECT = $(TARGET).o

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(OBJECT)
	$(LD) -o $@ $^

$(OBJECT): $(SOURCE)
	$(AS) -o $@ $<

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f *.o $(TARGET)
