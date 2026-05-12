enum AttachmentType { photo, video, document, audio, other }

enum UploadedByType { landlord, tenant, contractor, system }

class TicketAttachment {
  const TicketAttachment({
    required this.id,
    required this.ticketId,
    required this.fileName,
    required this.fileUrl,
    required this.mimeType,
    required this.attachmentType,
    required this.uploadedByType,
    required this.uploadedAt,
    this.notes,
  });

  final String id;
  final String ticketId;
  final String fileName;
  final String fileUrl;
  final String mimeType;
  final AttachmentType attachmentType;
  final UploadedByType uploadedByType;
  final DateTime uploadedAt;
  final String? notes;
}
