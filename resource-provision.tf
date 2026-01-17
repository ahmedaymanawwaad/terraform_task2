resource "null_resource" "file_creator" {
  provisioner "local-exec" {
    command = "echo 'created using terraform' > created-using-tf.txt"
  }
}
