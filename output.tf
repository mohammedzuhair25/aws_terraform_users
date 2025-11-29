output "iam_user_names" {
  value = [
    for u in aws_iam_user.users : u.name
  ]
}

output "user_passwords" {
  value = {
    for idx, profile in aws_iam_user_login_profile.users :
    aws_iam_user.users[idx].name => profile.password
  }
  sensitive = true
}