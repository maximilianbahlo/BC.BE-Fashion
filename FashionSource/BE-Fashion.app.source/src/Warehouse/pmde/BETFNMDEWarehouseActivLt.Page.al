/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407718 "BET FN MDE Warehouse Activ Lt"
{
    Caption = 'Warehouse Activities';
    Editable = false;
    PageType = List;
    SourceTable = "Warehouse Activity Header";
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = Warehouse;
                    StyleExpr = StyleMeAssigned_G;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    StyleExpr = StyleMeAssigned_G;
                    ToolTip = 'Specifies the Shipment Date.';
                }
                field("Total Quantity Outstand. Take"; Rec."BET FN Total Qty Outstd Take")
                {
                    ApplicationArea = All;
                    StyleExpr = StyleMeAssigned_G;
                }
                field("Assigned User ID"; Rec."Assigned User ID")
                {
                    ApplicationArea = Warehouse;
                    StyleExpr = StyleMeAssigned_G;
                    ToolTip = 'Specifies the ID of the user who is responsible for the document.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Line")
            {
                Caption = 'Line';
                Image = Line;
                action(Card)
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Card';
                    Image = EditLines;
                    ShortcutKey = 'Shift+F7';
                    ToolTip = 'View or change detailed information about the record on the document or journal line.';

                    trigger OnAction()
                    begin
                        case Rec.Type of
                            Rec.Type::"Put-away":
                                Page.Run(Page::"Warehouse Put-away", Rec);
                            Rec.Type::Pick:
                                Page.Run(Page::"Warehouse Pick", Rec);
                            Rec.Type::Movement:
                                Page.Run(Page::"Warehouse Movement", Rec);
                            Rec.Type::"Invt. Put-away":
                                Page.Run(Page::"Inventory Put-away", Rec);
                            Rec.Type::"Invt. Pick":
                                Page.Run(Page::"Inventory Pick", Rec);
                            Rec.Type::"Invt. Movement":
                                Page.Run(Page::"Inventory Movement", Rec);
                        end;
                    end;
                }
            }
        }
        area(Reporting)
        {
            action("Put-away List")
            {
                ApplicationArea = Warehouse;
                Caption = 'Put-away List';
                Image = "Report";
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";
                RunObject = report "Put-away List";
                ToolTip = 'View or print a detailed list of items that must be put away.';
            }
            action("Picking List")
            {
                ApplicationArea = Warehouse;
                Caption = 'Picking List';
                Image = "Report";
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";
                RunObject = report "Picking List";
                ToolTip = 'View or print a detailed list of items that must be picked.';
            }
            action("Warehouse Movement List")
            {
                ApplicationArea = Warehouse;
                Caption = 'Warehouse Movement List';
                Image = "Report";
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";
                RunObject = report "Movement List";
                ToolTip = 'View or print a detailed list of items that must be moved within the warehouse.';
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.Caption := FormCaption();
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyle();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        exit(Rec.FindFirstAllowedRec(CopyStr(Which, 1, 1024)));
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        exit(Rec.FindNextAllowedRec(Steps));
    end;

    trigger OnOpenPage()
    begin
        Rec.ErrorIfUserIsNotWhseEmployee();
    end;

    var
        StyleMeAssigned_G: Text;

    local procedure FormCaption(): Text[250]
    var
        InventoryMovementListLbl: Label 'Inventory Movement List', MaxLength = 250;
        InventoryPickListLbl: Label 'Inventory Pick List', MaxLength = 250;
        InventoryPutawayListLbl: Label 'Inventory Put-away List', MaxLength = 250;
        WhseActivityListLbl: Label 'Warehouse Activity List', MaxLength = 250;
        WhseMovementListLbl: Label 'Warehouse Movement List', MaxLength = 250;
        WhsePickListLbl: Label 'Warehouse Pick List', MaxLength = 250;
        WhsePutawayListLbl: Label 'Warehouse Put-away List', MaxLength = 250;
    begin
        case Rec.Type of
            Rec.Type::"Put-away":
                exit(WhsePutawayListLbl);
            Rec.Type::Pick:
                exit(WhsePickListLbl);
            Rec.Type::Movement:
                exit(WhseMovementListLbl);
            Rec.Type::"Invt. Put-away":
                exit(InventoryPutawayListLbl);
            Rec.Type::"Invt. Pick":
                exit(InventoryPickListLbl);
            Rec.Type::"Invt. Movement":
                exit(InventoryMovementListLbl);
            else
                exit(WhseActivityListLbl);
        end;
    end;

    local procedure SetStyle()
    begin
        StyleMeAssigned_G := '';
        if Rec."Assigned User ID" <> '' then
            StyleMeAssigned_G := 'Strong'
    end;
}

