local function rotate90(vec)
    local nvec = {}
    local x = vec[1] or vec.x
    local y = vec[2] or vec.y
    nvec.x = -y
    nvec.y = x
    return nvec
end

return
{
  width = 542,
  height = 263,
  shift = util.by_pixel( 39, 1.5),
  line_length = 4,
  filenames = {
    "-1.png",
    -- "-2.png",
  },
  lines_per_file = 8,
}
