output "volume_id" {
  value = aws_ebs_volume.ebs
}

output "attachment_id" {
  value = aws_volume_attachment.ebs-attachment
}
