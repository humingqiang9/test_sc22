-- Function to merge two lists in Haskell
mergeLists :: [a] -> [a] -> [a]
mergeLists xs ys = xs ++ ys

-- Alternative implementation with explicit recursion
mergeListsRec :: [a] -> [a] -> [a]
mergeListsRec [] ys = ys
mergeListsRec (x:xs) ys = x : mergeListsRec xs ys

-- Example usage
main :: IO ()
main = do
    let list1 = [1, 2, 3]
    let list2 = [4, 5, 6]
    let merged = mergeLists list1 list2
    putStrLn $ "Merged list: " ++ show merged
    
    let mergedRec = mergeListsRec list1 list2
    putStrLn $ "Merged list (recursive): " ++ show mergedRec