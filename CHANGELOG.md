CHANGELOG
=========

v1.6.0\_2
---------
Jan 2, 2027

- Fixed an issue that could prevent uploaded content from being read correctly depending on the format of the data sent. (#5, #6, Thanks to @xzsxhcs)
  - Multipart boundary $cutter is passed unescaped as a regex to split()
  - Content-Disposition match lacks /m modifier

