/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
page 5232593 "BET FN Item Requests"
{
    AccessByPermission = tabledata "BET FN Item Request Header" = r;
    Caption = 'Item Requests';
    Editable = false;
    PageType = List;
    CardPageId = "BET FN Item Request";
    SourceTable = "BET FN Item Request Header";
    UsageCategory = Lists;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Item Request Setup" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(No; Rec."No.")
                {
                    ;
                }
                field(LocationCode; Rec."Location Code")
                {
                    Visible = false;
                }
                field(OrderDate; Rec."Order Date")
                {
                }
                field(LastReceiptDate; Rec."Last Receipt Date")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field(Status; Rec.Status)
                {
                    StyleExpr = StatusStyleTxt;
                }
                field(Name; Rec.Name)
                {
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    DecimalPlaces = 0 : 2;
                }
                field("Contact informed"; Rec."Contact informed")
                {
                    ToolTip = 'Specifies if the contact received the information about the status of the request.';
                }
            }
        }
        area(FactBoxes)
        {
            part(ItemRequestArchiveSubpage; "BET FN Item Request Subpage")
            {
                Caption = 'Items';
                Editable = false;
                SubPageLink = "Document No." = field("No.");
            }
            systempart(Control73702; Links)
            {
            }
            systempart(Control73701; Notes)
            {
            }
        }
    }

    actions
    {

        area(Processing)
        {
            action("View archiv entries")
            {
                ApplicationArea = All;
                Caption = 'Archiv entries';
                ToolTip = 'view all archiv entries for the current document.';
                Image = ShowList;
                RunObject = page "BET FN Item Request Archives";
            }
            action(ArchiveDocument)
            {
                ToolTip = 'Execute archive document.';
                Caption = 'Archive Document';
                Image = Archive;
                Visible = ArchiveIsActive;

                // for Tablet visiblity
                Scope = Repeater;

                trigger OnAction()
                var
                    BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                begin
                    if ConfirmManagement.GetResponse(StrSubstNo(ConfirmArchiveEntryQst, Rec."No."), false) then
                        BETFNItemRequestMgt.ArchiveItemRequest(Rec);
                end;
            }
        }
        area(Navigation)
        {
            action(Setup)
            {
                Caption = 'Item Request Setup';
                ToolTip = 'Set up all the prerequisites and choices for the item requests.';
                Image = Setup;
                RunObject = page "BET FN Item Request Setup";
            }
            action(ContactCard)
            {
                ToolTip = 'View or edit the current contact.';
                Caption = 'Contact';
                Image = CustomerContact;
                RunObject = page "Contact Card";
                RunPageLink = "No." = field("Contact No.");
            }
        }
        area(Promoted)
        {
            group(Category_Category8)
            {
                Caption = 'Archive';
                actionref("View archiv entries_Promoted"; "View archiv entries")
                {
                }
                actionref(ArchiveDocument_Promoted; ArchiveDocument)
                {
                }
            }
            group(Category_Category7)
            {
                Caption = 'Navigate';

                actionref(Setup_Promoted; Setup)
                {
                }
                actionref(ContactCard_Promoted; ContactCard)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        StatusStyleTxt := Rec.GetStatusStyleText();
    end;

    trigger OnOpenPage()
    begin
        CheckArchiveIsActiv();
    end;

    var
        ArchiveIsActive: Boolean;
        ConfirmArchiveEntryQst: Label 'You will archive the document No = %1 \\Do you want to continue?', Comment = '%1: Document no.';
        StatusStyleTxt: Text;

    /// <summary>
    /// Checks if Archive Is Active in the Setup and sets the ArchiveIsActive variable to control the Archive-Actions.
    /// </summary>
    local procedure CheckArchiveIsActiv()
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
    begin
        BETFNItemRequestSetup.Get();
        if BETFNItemRequestSetup."Archive Document" = true then
            ArchiveIsActive := true
        else
            ArchiveIsActive := false;
    end;
}