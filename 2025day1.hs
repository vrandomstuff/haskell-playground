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

main :: IO ()
main = do
  input <- getContents
  print ("p1: " ++ p1 (input))
