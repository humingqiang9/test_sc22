# humingqiang9-test_sc22

## Haskell Program: Random File Writer

This repository contains a Haskell program that reads user input and saves it to a file with a random name.

### Description

The program `random_file_writer.hs` implements the following functionality:

1. Reads user input line by line until an empty line is entered
2. Generates a random filename combining:
   - A prefix "output_"
   - A timestamp in the format YYYYMMDD_HHMMSS
   - A random number between 100000 and 999999
   - Extension ".txt"
3. Saves the user's text to the randomly named file
4. Informs the user of the filename where the text was saved

### How to use

To compile and run the program, you'll need the GHC compiler installed:

```bash
# Compile the program
ghc random_file_writer.hs -o random_file_writer

# Run the program
./random_file_writer
```

### Example usage

After running the program, you'll see a message requesting text input:

```
Programa para salvar entrada do usuário em arquivo com nome aleatório
Digite seu texto (pressione Enter em uma linha vazia para finalizar):
```

You can type multiple lines of text. When you enter an empty line (by pressing Enter), the program will:

1. Generate a unique filename (e.g., `output_20231201_143022_458293.txt`)
2. Save the typed text to that file
3. Show a message confirming the saved filename

### Dependencies

The program uses the following standard Haskell libraries:

- `System.Random`: for generating random numbers
- `System.IO`: for input/output operations
- `Control.Monad`: for monadic constructs
- `Data.Time`: for timestamp manipulation
- `Data.Time.Format`: for formatting timestamps

### Generated file

The program will create `.txt` files in the current directory with names in the format:
`output_YYYYMMDD_HHMMSS_RRRRRR.txt`

Where:
- `YYYYMMDD_HHMMSS` is the current date and time
- `RRRRRR` is a 6-digit random number