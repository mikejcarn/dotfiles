local colors = {
	black = "#050A0D",
	white = "#E0FBFF",
	red = "#FF3355",
	green = "#66E639",
	blue = "#3DA8FF",
	yellow = "#FFE93D",
	gray = "#2E4552",
	darkgray = "#0F1B21",
	lightgray = "#7FA3B3",
	inactivegray = "#3E5A69",
	purple = "#C74DFF",
	pink = "#FF3DC8",
}

return {
	normal = {
		a = { bg = colors.pink, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.pink },
		c = { bg = colors.black, fg = colors.pink },
	},
	insert = {
		a = { bg = colors.blue, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.blue },
		c = { bg = colors.black, fg = colors.blue },
	},
	visual = {
		a = { bg = colors.purple, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.purple },
		c = { bg = colors.black, fg = colors.purple },
	},
	replace = {
		a = { bg = colors.yellow, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.yellow },
		c = { bg = colors.black, fg = colors.yellow },
	},
	command = {
		a = { bg = colors.green, fg = colors.black, gui = "bold" },
		b = { bg = colors.black, fg = colors.green },
		c = { bg = colors.black, fg = colors.green },
	},
	inactive = {
		a = { bg = colors.black, fg = colors.gray, gui = "bold" },
		b = { bg = colors.darkgray, fg = colors.gray },
		c = { bg = colors.black, fg = colors.gray },
	},
}
