namespace BeTerna.Fashion.WAIRConnector;
using Wair.Connector.Api.Image;

tableextension 5241086 "WAIR Attachment Type" extends "BET FN Attachment Type"
{
    fields
    {
        field(5241082; "WAIR Attachment Type"; Enum "Image Type WRG")
        {
            DataClassification = CustomerContent;
            InitValue = "Unknown"; // Default value, adjust as necessary
            Caption = 'WAIR Attachment Type';
            ToolTip = 'Specifies the type of attachment for WAIR integration.';
            ObsoleteState = Pending;
            ObsoleteReason = '#51287 Pending removal - Dependency changed (will be removed soon)';
            ObsoleteTag = '29.1';
        }
    }
}