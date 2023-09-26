page 5581078 "BET FN Whse. Rcpt. Fr. List"
{
    ApplicationArea = All;
    Caption = 'Whse. Receipt Freight List';
    PageType = Card;
    SourceTable = "BET FN Whse. Rcpt. Freight H.";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the document.';
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(Rec, xRec) then
                            CurrPage.Update(false);
                    end;
                }

                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of the vendor that sent the packages.';
                    Editable = false;
                }

                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the vendor that sent the packages.';
                    Editable = false;
                }

                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of the document.';
                    Editable = false;
                }

                field(ScanField; ScanField)
                {
                    ApplicationArea = All;
                    Caption = 'Scan Field';
                    ToolTip = 'Allows you to enter a warehouse receipt package number to create a new line in the warehouse receipt freight list.';
                    trigger OnValidate()
                    begin
                        BETFNWhseRcptFrMgt.ScanPackageNo(Rec, ScanField);
                    end;
                }
            }

            group(Information)
            {
                Caption = 'Information';
                Editable = false;

                field("Created From"; Rec."Created From")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which user created the document.';
                }

                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the document was created.';
                }

                field("Created Time"; Rec."Created Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time the document was created.';
                }

                field("Finished From"; Rec."Finished From")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which user finished the document.';
                }

                field("Finished Date"; Rec."Finished Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the document was finished.';
                }

                field("Finished Time"; Rec."Finished Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time the document was finished.';
                }
            }

            part(Subpage; "BET FN Whse. Rcpt. Fr. Sub")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GetWhseRcptPackages)
            {
                Caption = 'Get Whse. Receipt Packages';
                ToolTip = 'Opens an overview of all open receipt packages of the vendor to include them in the warehouse receipt freight list.';
                ApplicationArea = All;
                Image = GetSourceDoc;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    BETFNWhseRcptFrMgt.SelectWhseRcptPackages(Rec);
                end;
            }

            action(Release)
            {
                Caption = 'Release';
                ToolTip = 'Marks the document and the packages it contains as shipped.';
                ApplicationArea = All;
                Image = ReleaseShipment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    BETFNWhseRcptFrMgt.Release(Rec);
                end;
            }

            action(CreateWhseReceipt)
            {
                Caption = 'Create Whse. Receipts';
                ToolTip = 'Creates warehouse receipts based on the receipt packages of this freight list.';
                ApplicationArea = All;
                Image = NewReceipt;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    BETFNWhseRcptFrMgt.CreateWhseReceipt(Rec);
                end;
            }

            action(ReOpen)
            {
                Caption = 'Reopen';
                ToolTip = 'Returns the document and the packages it contains to the Open state.';
                ApplicationArea = All;
                Image = ReOpen;
                trigger OnAction()
                begin
                    BETFNWhseRcptFrMgt.ReOpen(Rec);
                end;
            }
        }

        area(Navigation)
        {
            action(WhseReceipts)
            {
                Caption = 'Warehouse Receipts';
                ToolTip = 'Opens a list of all warehouse receipts created from the warehouse receipt freight list.';
                ApplicationArea = All;
                Visible = false;
                Image = Receipt;
                RunObject = Page "Warehouse Receipts";
                RunPageLink = "BET FN Whse. Rcpt. Freight No." = field("No.");
            }
        }

        area(Reporting)
        {
            action(WhseRcptFreightList)
            {
                Caption = 'Whse. Receipt Freight List';
                ToolTip = 'Prints the warehouse receipt freight list with all included items.';
                ApplicationArea = All;
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    BETFNWhseRcptFrMgt.PrintWhseRcptFreightList(Rec);
                end;
            }
        }
    }

    var
        BETFNWhseRcptFrMgt: Codeunit "BET FN Whse. Rcpt. Fr. Mgt.";
        ScanField: Code[20];

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        if UserSetup."BET FN Vendor No." <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetRange("Vendor No.", UserSetup."BET FN Vendor No.");
            Rec.FilterGroup(0);
        end;
    end;
}
