/// <summary>
/// Page BET FN Post Consumptions (ID 5407610).
/// </summary>
page 5407610 "BET FN Post Consumptions"
{
    AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
    ApplicationArea = All;
    Caption = 'Post Component Consumptions';
    PageType = List;
    Editable = false;
    SourceTable = "BET FN Post Consumptions";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Created at"; Rec."SystemCreatedAt")
                {
                    Caption = 'Created at';
                    ToolTip = 'Specifies the value of the Created at field.';
                }
                field("Created from"; FNHelperFuncs.GetUserNameFromSecurityId(Rec."SystemCreatedBy"))
                {
                    Caption = 'Created by';
                    ToolTip = 'Specifies the value of the Created by field.';
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Not Needed"; Rec."Not Needed")
                {
                }
                field(Posted; Rec.Posted)
                {
                }
                field("Posted at"; Rec."Posted at")
                {
                }
                field("Purch. Rcpt. No."; Rec."Purch. Rcpt. No.")
                {
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.';
                }
                field(SystemCreatedBy; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemCreatedBy))
                {
                    Caption = 'Created by User';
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
                field(SystemModifiedBy; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemModifiedBy))
                {
                    Caption = 'Modified by User';
                    ToolTip = 'Specifies the value of the SystemModifiedBy field.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group(Function)
            {
                Caption = 'Function';
                action(ResetError)
                {
                    Caption = 'Reset Error';
                    ToolTip = 'Reset the current error. Then it is possible to post manually or with NAS.';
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
                    Caption = 'Post Line';
                    ToolTip = 'Post the line manually.';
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

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";
}
