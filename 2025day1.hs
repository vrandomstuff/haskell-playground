p1 :: String -> Int
p1 input =
  let split = lines input
  in
  snd $ foldl (\acc line ->
           let newDial =
                 if line !! 0 == 'L'
                 then
                   let numStr = drop 1 line
                       num = read numStr :: Int
                   in
                   (fst acc - num) `mod` 100
                 else -- should be R
                   let numStr = drop 1 line
                       num = read numStr :: Int
                   in
                   (fst acc + num) `mod` 100
           in
           let newCode = if newDial == 0 then snd acc + 1 else snd acc
           in
           (newDial, newCode)
        ) (50, 0) split -- dial, code

p2 :: String -> Int
p2 input =
  let split = lines input
  in
    snd $ foldl (\(dial, code) line ->
                   let numStr = drop 1 line
                       num = read numStr :: Int
                   in
                     if line !! 0 == 'L'
                     then
                       let (newDial, newCode, _) = until (\(_, _, steps) -> steps == num) (\(iDial, iCode, steps) ->
                                                                 let newDial = (iDial - 1) `mod` 100
                                                                     newCode = if newDial == 0 then iCode + 1 else iCode
                                                                 in
                                                                   (newDial, newCode, steps + 1)
                                                              ) (dial, code, 0)
                       in
                         (newDial, newCode)
                     else if line !! 0 == 'R'
                     then
                       let (newDial, newCode, _) = until (\(_, _, steps) -> steps == num) (\(iDial, iCode, steps) ->
                                                                 let newDial = (iDial + 1) `mod` 100
                                                                     newCode = if newDial == 0 then iCode + 1 else iCode
                                                                 in
                                                                   (newDial, newCode, steps + 1)
                                                              ) (dial, code, 0)
                       in
                         (newDial, newCode)
                     else
                       (dial, code) -- unreachable for expected input
                ) (50, 0) split
main :: IO ()
main = do
  input <- getContents
  putStrLn ("p1: " ++ show(p1 (input)))
  putStrLn ("p2: " ++ show(p2 (input)))
