/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407877 "BET FN Purch Ord Arch Subp Ext" extends "Purchase Order Archive Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addafter("Document &LineTracking")
        {
            action("BET FN DocCommissionLines")
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Commission Lines';
                Image = LineDiscount;
                RunObject = page "BET FN Document Comm Lns Arch";
                RunPageLink = Type = const(Purchase),
                                  "Document Type" = field("Document Type"),
                                  "Document No." = field("Document No."),
                                  "Document Line No." = field("Line No."),
                                  "Doc. No. Occurrence" = field("Doc. No. Occurrence"),
                                  "Version No." = field("Version No.");
                RunPageMode = View;
            }
            action("BET FN Cancel Entries")
            {
                ApplicationArea = All;
                Caption = 'Cancel Entries Archive';
                ToolTip = 'Cancel Entries Archive';
                Image = CancelledEntries;
                Visible = UseCancelEntries;
                Enabled = UseCancelEntries;
                RunObject = page "BET FN Purch Canc. Entries Ar.";
                RunPageLink = "Document Type" = field("Document Type"),
                              "Document No." = field("Document No."),
                              "Document Line No." = field("Line No."),
                              "Doc. No. Occurrence" = field("Doc. No. Occurrence"),
                              "Version No." = field("Version No.");
                RunPageMode = View;
            }
        }
    }

    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        UseCancelEntries: Boolean;

    trigger OnOpenPage()
    begin
        UseCancelEntries := BETFNFeatureKeyMgt.IsCancelEntryEnabled()
    end;

}
