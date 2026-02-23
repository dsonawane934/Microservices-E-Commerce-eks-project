resource "aws_iam_instance_profile" "instance-profile" {
  name = "yaswanth-profile2"
  role = aws_iam_role.iam-role.name
}
