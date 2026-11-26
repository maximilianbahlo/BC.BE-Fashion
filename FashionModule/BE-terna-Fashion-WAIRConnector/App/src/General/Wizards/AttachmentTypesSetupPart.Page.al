namespace BeTerna.Fashion.WAIRConnector;
using Wair.Connector.Api.Image;

page 5241093 "Attachment Types Setup Part"
{
    Caption = 'Attachment Types Setup';
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "BET FN Attachment Type";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(AttachmentTypes)
            {
                field("Code"; Rec."Code")
                {

                }
                field(Description; Rec.Description)
                {

                }
                field("WAIR Attachment Type"; Rec."WAIR Attachment Type")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#51287 Pending removal - Dependency changed (will be removed soon)';
                    ObsoleteTag = '29.1';
                    Visible = false;
                }
            }
        }
    }
}