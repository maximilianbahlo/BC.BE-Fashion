/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407904 "BET FN Sales Ord Arch Subp Ext" extends "Sales Order Archive Subform"
{
    layout
    {
        addafter("Return Reason Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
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
        addafter("Document &Line Tracking")
        {
#pragma warning disable AL0432
            action("BET FN DocCommissionLines")
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Commission Lines';
                Image = LineDiscount;
                RunObject = page "BET FN Document Comm Lns Arch";
                RunPageLink = Type = const(Sale),
                                  "Document Type" = field("Document Type"),
                                  "Document No." = field("Document No."),
                                  "Document Line No." = field("Line No."),
                                  "Doc. No. Occurrence" = field("Doc. No. Occurrence"),
                                  "Version No." = field("Version No.");
                RunPageMode = View;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
            }
#pragma warning restore AL0432
            action("BET FN Cancel Entries")
            {
                ApplicationArea = All;
                Caption = 'Cancel Entries Archive';
                ToolTip = 'Cancel Entries Archive';
                Image = CancelledEntries;
                Visible = UseCancelEntries;
                Enabled = UseCancelEntries;
                RunObject = page "BET FN Sales Canc. Entries Ar.";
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
