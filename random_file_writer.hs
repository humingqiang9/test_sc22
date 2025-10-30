import System.Random
import System.IO
import Control.Monad
import Data.Time
import Data.Time.Format

-- Gera um nome de arquivo aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Gera um número aleatório
    randomNum <- randomRIO (100000, 999999) :: IO Int
    -- Obtém timestamp atual para tornar o nome mais único
    currentTime <- getCurrentTime
    let timestamp = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    return $ "output_" ++ timestamp ++ "_" ++ show randomNum ++ ".txt"

-- Lê entrada do usuário até que uma linha vazia seja digitada
readUserInput :: IO String
readUserInput = do
    putStrLn "Digite seu texto (pressione Enter em uma linha vazia para finalizar):"
    lines <- readLines []
    return $ unlines lines
  where
    readLines acc = do
        line <- getLine
        if null line
            then return $ reverse acc
            else readLines (line : acc)

main :: IO ()
main = do
    putStrLn "Programa para salvar entrada do usuário em arquivo com nome aleatório"
    
    -- Lê a entrada do usuário
    userInput <- readUserInput
    
    -- Gera um nome de arquivo aleatório
    fileName <- generateRandomFileName
    
    -- Escreve a entrada no arquivo
    writeFile fileName userInput
    
    putStrLn $ "Texto salvo no arquivo: " ++ fileName