{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE ImportQualifiedPost #-}

module Main (main) where

import Debug.Trace
import Data.Functor.Sum
import Data.List qualified as L
import Data.Text qualified as T
import Text.Read


-- this actually not needed
isNotAIdAtall :: Int -> Bool
isNotAIdAtall productId = L.isPrefixOf "0" $ show productId

isInvalidId :: Int -> Bool
isInvalidId productId =
  let str = show productId
      idLength = length str
      half = div idLength 2
      (firstHalf, secondHalf) = splitAt half str
   in firstHalf == secondHalf

substrings :: T.Text -> [T.Text]
substrings xs =
    [ T.take len (T.drop start xs)
    | start <- [0 .. T.length xs - 1]
    , len   <- [1 .. T.length xs - start]
    ]


onlyConsistOf :: T.Text -> Int -> T.Text -> Bool
onlyConsistOf _ 1 "" = False
onlyConsistOf _ _ "" = True
onlyConsistOf x i xs
    | x `T.isPrefixOf` xs = maybe False (onlyConsistOf x (i + 1)) (T.stripPrefix x xs)
    | otherwise = False

isInvalidId2 :: Int -> Bool
isInvalidId2 productId =
    let str = T.pack $ show productId
        idLength = T.length str
        parts = substrings str
        pred part = onlyConsistOf part 0 str
    in any pred parts

main :: IO ()
main = do
  content <- readFile "data.txt"
  let ranges :: [[Int]]
      ranges =
        [ [lower' .. higher']
        | range <- T.split (== ',') (T.pack content)
        , [lower, higher] <- [T.split (== '-') range]
        , Just lower' <- [readMaybe $ T.unpack lower]
        , Just higher' <- [readMaybe $ T.unpack higher]
        ]
      filteredRanges =
        sum (map (sum . filter (liftA2 (||) isInvalidId2 isInvalidId)) ranges)
  print filteredRanges
