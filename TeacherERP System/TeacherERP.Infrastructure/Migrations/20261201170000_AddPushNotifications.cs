using System;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;
using TeacherERP.Infrastructure.Data;

#nullable disable

namespace TeacherERP.Infrastructure.Migrations;

[DbContext(typeof(AppDbContext))]
[Migration("20261201170000_AddPushNotifications")]
public partial class AddPushNotifications : Migration
{
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.AddColumn<DateTime>(
            name: "PushSentAt",
            table: "Notifications",
            type: "datetime2",
            nullable: true);

        migrationBuilder.CreateIndex(
            name: "IX_Notifications_PushSentAt",
            table: "Notifications",
            column: "PushSentAt");

        migrationBuilder.CreateTable(
            name: "PushDeviceTokens",
            columns: table => new
            {
                Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                UserId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                Token = table.Column<string>(type: "nvarchar(max)", maxLength: 4096, nullable: false),
                TokenHash = table.Column<string>(type: "nvarchar(64)", maxLength: 64, nullable: false),
                Platform = table.Column<string>(type: "nvarchar(16)", maxLength: 16, nullable: false),
                CreatedAt = table.Column<DateTime>(type: "datetime2", nullable: false),
                UpdatedAt = table.Column<DateTime>(type: "datetime2", nullable: true)
            },
            constraints: table =>
            {
                table.PrimaryKey("PK_PushDeviceTokens", x => x.Id);
                table.ForeignKey(
                    name: "FK_PushDeviceTokens_AspNetUsers_UserId",
                    column: x => x.UserId,
                    principalTable: "AspNetUsers",
                    principalColumn: "Id",
                    onDelete: ReferentialAction.Cascade);
            });

        migrationBuilder.CreateIndex(
            name: "IX_PushDeviceTokens_TokenHash",
            table: "PushDeviceTokens",
            column: "TokenHash",
            unique: true);

        migrationBuilder.CreateIndex(
            name: "IX_PushDeviceTokens_UserId",
            table: "PushDeviceTokens",
            column: "UserId");
    }

    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropTable(name: "PushDeviceTokens");
        migrationBuilder.DropIndex(name: "IX_Notifications_PushSentAt", table: "Notifications");
        migrationBuilder.DropColumn(name: "PushSentAt", table: "Notifications");
    }
}
