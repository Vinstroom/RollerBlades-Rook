-- rook/scoring.lua

--- Calculates and returns the difficulty score of a given move history.
-- The score is calculated as the sum of all moves in the history.
--
-- @param moveHistory table A table of strings representing the move history
-- @return number The difficulty score for the given move history
function getDifficultyScore(moveHistory)
    local score = 0
    for _, move in ipairs(moveHistory) do
        score = score + #move
    end
    return score
end

--- Normalizes and formats the difficulty score as a string.
-- The score is divided by 10 and rounded to the nearest integer.
-- If the score is too high, it is replaced with 'EXTREME'.
--
-- @param score number The difficulty score to normalize and format
-- @return string The normalized and formatted difficulty score as a string
function normalizeScore(score)
    local normalizedScore = math.floor(score / 10 + 0.5)
    if normalizedScore > 999 then
        return 'EXTREME'
    end
    return tostring(normalizedScore)
end
