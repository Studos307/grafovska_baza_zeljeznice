:style
node.Postaja {
  diameter: 35px;
  caption: '{ime}';
  color: grey;
}
node.Postaja[vrste = "automatska odjavnica"] { color: green; }
node.Postaja[vrste = "kolodvor"] { color: blue; }
node.Postaja[vrste = "otpremnistvo"] { color: orange; }
node.Postaja[vrste = "rasputnica"] { color: red; }
node.Postaja[vrste = "stajaliste"] { color: purple; }
node.Postaja[vrste = "otpremnistvo"][vrste = "stajaliste"] { color: orange; }
node.Postaja[vrste = "rasputnica"][vrste = "stajaliste"] { color: red; }