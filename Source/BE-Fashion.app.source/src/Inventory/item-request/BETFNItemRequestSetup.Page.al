page 5232651 "BET FN Item Request Setup"
{
    Caption = 'Item Request Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Item Request Setup";
    UsageCategory = Administration;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Location Group"; Rec."Availability Location Group")
                {
                }
                field("Open Matrix for Scan"; Rec."Open Matrix for Scan")
                {
                }
            }
            group("Transfer Options")
            {
                Caption = 'Transfer Options';
                field("Forward Cancel Transfer Order"; Rec."Forward Cancel Transfer Order")
                {
                }
                field("Tranfer-from Location Calc."; Rec."Tranfer-from Location Calc.") // 
                {
                }
                field("Release Transfer Orders"; Rec."Release Transfer Orders")
                {
                }
                field("Rejection Date Formula"; Rec."Rejection Date Formula")
                {
                }
                field("Cancel Reason necessary"; Rec."Cancel Reason necessary")
                {
                }
            }
            group(NoSeries)
            {
                Caption = 'No. Series';
                field(ItemRequestNos; Rec."Item Request Nos.")
                {
                }
            }
            group(Archiving)
            {
                Caption = 'Archiving';

                field("Archive Document"; Rec."Archive Document")
                {
                }
            }
            group("Mandatory Fields")
            {
                Caption = 'Mandatory Fields';
                field("Salesperson mandatory"; Rec."Salesperson mandatory")
                {
                }
                field("Address mandatory"; Rec."Address mandatory")
                {
                }
                field("Post-Code mandatory"; Rec."Post-Code mandatory")
                {
                }
                field("City mandatory"; Rec."City mandatory")
                {
                }
                field("Country/Region mandatory"; Rec."Country/Region mandatory")
                {
                }
                field("E-Mail mandatory"; Rec."E-Mail mandatory")
                {
                }
                field("Phone No. mandatory"; Rec."Phone No. mandatory")
                {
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
