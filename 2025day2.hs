range :: Int -> Int -> [Int]
range a b = [min a b .. max a b]
-- Stolen code from GHC lines" impl that is modified slightly
-- Copyright 2004, The University Court of the University of Glasgow.

-- All rights reserved.

-- Redistribution and use in source and binary forms, with or without modification, are permitted provided that the following conditions are met:

--    Redistributions of source code must retain the above copyright notice, this list of conditions and the following disclaimer.
--    Redistributions in binary form must reproduce the above copyright notice, this list of conditions and the following disclaimer in the documentation and/or other materials provided with the distribution.
--    Neither name of the University nor the names of its contributors may be used to endorse or promote products derived from this software without specific prior written permission.

-- THIS SOFTWARE IS PROVIDED BY THE UNIVERSITY COURT OF THE UNIVERSITY OF GLASGOW AND THE CONTRIBUTORS "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE UNIVERSITY COURT OF THE UNIVERSITY OF GLASGOW OR THE CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

split :: String -> Char -> [String]
-- Somehow GHC doesn't detect the selector thunks in the below code,
-- so s' keeps a reference to the first line via the pair and we have
-- a space leak (cf. #4334).
-- So we need to make GHC see the selector thunks with a trick.
split s deli =  cons (case break (== deli) s of
                                    (l, s') -> (l, case s' of
                                                    []      -> []
                                                    _:s''   -> split s'' deli))
  where
    cons ~(h, t)        =  h : t
-- End BSD3 licensed code
p1Check :: Int -> Bool
p1Check n =
    let s = show (abs n)
        len = length s
    in len `mod` 2 == 0 &&
       take (len `div` 2) s == drop (len `div` 2) s

p2Check :: Int -> Bool
p2Check n =
    let s = show (abs n)
        len = length s
    in any (\i ->
        len `mod` i == 0 &&
        concat (replicate (len `div` i) (take i s)) == s
    ) [1 .. len `div` 2]
    
p1 :: String -> Int
p1 input =
  let splited = split input ','
  in
    sum $ foldl (\invalidNums line ->
             let rangeStrArr = split line '-'
                 rangeArr :: [Int] = map read rangeStrArr
                 numbers = range (rangeArr !! 0) (rangeArr !! 1)
             in
               invalidNums ++ filter p1Check numbers
          ) [] splited

p2 :: String -> Int
p2 input =
  let splited = split input ','
  in
    sum $ foldl (\invalidNums line ->
             let rangeStrArr = split line '-'
                 rangeArr :: [Int] = map read rangeStrArr
                 numbers = range (rangeArr !! 0) (rangeArr !! 1)
             in
               invalidNums ++ filter p2Check numbers
          ) [] splited

main :: IO ()
main = do
  input <- getContents
  putStrLn ("p1: " ++ show (p1 input))
  putStrLn ("p2: " ++ show (p2 input))
