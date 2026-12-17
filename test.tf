resource "local_file" "testfile1" {
  filename = "abcd1.txt"
  content = "This the first file is created with terraform"
}

resource "local_file" "testfile2" {
  filename = "abcd2.txt"
  content = "This is the second file created with terraform"
}

resource "local_file" "testfile3" {
  filename = "abcd3.txt"
  content = "This is the third file is created with terraform"
}



