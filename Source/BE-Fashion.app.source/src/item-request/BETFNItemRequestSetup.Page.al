page 5232651 "BET FN Item Request Setup"
{
    Caption = 'Item Request Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Item Request Setup";
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Location Group"; Rec."Availability Location Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location group that is used to determine the displayed locations on the item request matrix.';
                }
                field("Open Matrix for Scan"; Rec."Open Matrix for Scan")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Matrix should always be opened after an item was scanned.';
                }
            }
            group("Transfer Options")
            {
                Caption = 'Transfer Options';
                field("Forward Cancel Transfer Order"; Rec."Forward Cancel Transfer Order")
                {
                    ToolTip = 'Specifies if the transfer order should be forwarded to another location calculated by "Forwarding Calculation" after the item request got rejected.';
                }
                field("Tranfer-from Location Calc."; Rec."Tranfer-from Location Calc.") // 
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which interface codeunit is used to calculate the transfer-from locations.';
                }
                field("Release Transfer Orders"; Rec."Release Transfer Orders")
                {
                    ToolTip = 'Specifies if all created transfer orders by the item request document will be released immediately.';
                    ApplicationArea = All;
                }
                field("Rejection Date Formula"; Rec."Rejection Date Formula")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period of time in which rejections exclude a re-inclusion of the location.';
                }
                field("Cancel Reason necessary"; Rec."Cancel Reason necessary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if a cancel reason is nessassary to reject a transfer order.';
                }
            }
            group(NoSeries)
            {
                Caption = 'No. Series';
                field(ItemRequestNos; Rec."Item Request Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Request number series.';
                }
            }
            group(Archiving)
            {
                Caption = 'Archiving';

                field("Archive Document"; Rec."Archive Document")
                {
                    ToolTip = 'Specifies if you want to archive the item request document.';
                    ApplicationArea = All;
                }
            }
            group("Mandatory Fields")
            {
                Caption = 'Mandatory Fields';
                field("Salesperson mandatory"; Rec."Salesperson mandatory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the salesperson field is nessessary for the item request.';
                }
                field("Address mandatory"; Rec."Address mandatory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the address of the contact is nessessary.';
                }
                field("Post-Code mandatory"; Rec."Post-Code mandatory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the post-code of the contact is nessessary.';
                }
                field("City mandatory"; Rec."City mandatory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the City of the contact is nessessary.';
                }
                field("Country/Region mandatory"; Rec."Country/Region mandatory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the country or region of the contact is nessessary.';
                }
                field("E-Mail mandatory"; Rec."E-Mail mandatory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the E-Mail of the contact is nessessary.';
                }
                field("Phone No. mandatory"; Rec."Phone No. mandatory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the phone number of the contact is nessessary.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
