page 5407610 "BET FN Post Consumptions"
{
    ApplicationArea = All;
    Caption = 'Post Component Consumptions';
    PageType = List;
    Editable = false;
    SourceTable = "BET FN Post Consumptions";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Created at"; Rec."Created at")
                {
                    ToolTip = 'Specifies the value of the Created at field.';
                }
                field("Created from"; Rec."Created from")
                {
                    ToolTip = 'Specifies the value of the Created from field.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the value of the Error Text field.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies the value of the Has Error field.';
                }
                field("Not Needed"; Rec."Not Needed")
                {
                    ToolTip = 'Specifies the value of the Not Needed field.';
                }
                field(Posted; Rec.Posted)
                {
                    ToolTip = 'Specifies the value of the Posted field.';
                }
                field("Posted at"; Rec."Posted at")
                {
                    ToolTip = 'Specifies the value of the Posted at field.';
                }
                field("Purch. Rcpt. No."; Rec."Purch. Rcpt. No.")
                {
                    ToolTip = 'Specifies the value of the Purch. Rcpt. No. field.';
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Order No. field.';
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.';
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedBy field.';
                }
                field(SystemId; Rec.SystemId)
                {
                    ToolTip = 'Specifies the value of the SystemId field.';
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedAt field.';
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedBy field.';
                }
            }
        }
    }
    Actions
    {
        area(processing)
        {
            group("Function")
            {
                Caption = 'Function';
                action(ResetError)
                {
                    ApplicationArea = All;
                    Caption = 'Reset Error';
                    Tooltip = 'Reset the current error. Then it is possible to post manually or with NAS.';
                    Ellipsis = true;
                    Image = GetLines;

                    trigger OnAction()
                    var
                        BETFNPostConsumptionsNAS: Codeunit "BET FN Post Consumptions NAS";
                    begin
                        Clear(BETFNPostConsumptionsNAS);
                        BETFNPostConsumptionsNAS.ResetErrorsPostConsumptionEntry(Rec);
                    end;
                }

                action(PostLine)
                {
                    ApplicationArea = All;
                    Caption = 'Post Line';
                    Tooltip = 'Post the line manually.';
                    Ellipsis = true;
                    Image = Post;

                    trigger OnAction()
                    var
                        BETFNPostConsumptionsNAS: Codeunit "BET FN Post Consumptions NAS";
                    begin
                        Clear(BETFNPostConsumptionsNAS);
                        BETFNPostConsumptionsNAS.SetReceiptNo(Rec."Purch. Rcpt. No.");
                        BETFNPostConsumptionsNAS.Run();
                    end;
                }
            }
        }
    }
}
