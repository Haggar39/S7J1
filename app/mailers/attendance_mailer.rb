class AttendanceMailer < ApplicationMailer

  default from: 'no-reply@eventfreeka.fr'

  def attendance_email(attendance)

    @attendance = attendance
    @event = attendance.event
    @admin = @event.admin

    mail(
      to: @admin.email,
      subject: 'Nouvelle participation !'
    )

  end

end