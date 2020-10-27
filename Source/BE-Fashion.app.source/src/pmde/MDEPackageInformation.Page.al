/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407723 "MDE Package Information"
{
    Caption = 'MDE Package Information';
    Editable = false;
    SourceTable = "Package Header";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            usercontrol(Xpansion; "Beterna.NavAddins.Xpansion")
            {

                trigger ControlAddInReady()
                begin
                    InitXpansionMDE;
                end;

                trigger XpansionControlEvent(nodeID: Text; eventName: Text; value: Text)
                begin
                    HandleXpansionMDE(nodeID, eventName, value);
                end;

                trigger CloseRequested()
                begin
                end;
            }
            group(Control5079201)
            {
                ShowCaption = false;
            }
            field("PackageHeader_GT.""No."""; PackageHeader_GT."No.")
            {
                Tooltip = 'Specifies the value of the Package No. field.';
                ApplicationArea = All;
                Caption = 'Package No.';
                Editable = false;
            }
            field("WarehouseShipmentHeader_GT.""No."""; WarehouseShipmentHeader_GT."No.")
            {
                Tooltip = 'Specifies the value of the Warehouse Shipment No. field.';
                ApplicationArea = All;
                Caption = 'Whs. Shipment No.';
                Editable = false;
            }
            field("PackageHeader_GT.Weight"; PackageHeader_GT.Weight)
            {
                Tooltip = 'Specifies the value of the Package Weight field.';
                ApplicationArea = All;
                BlankZero = true;
                Caption = 'Package Weight';
                DecimalPlaces = 0 : 2;
                Editable = false;
            }
            field("PackageHeader_GT.Quantity"; PackageHeader_GT.Quantity)
            {
                Tooltip = 'Specifies the value of the Package Quantity field.';
                ApplicationArea = All;
                BlankZero = true;
                Caption = 'Items in Package';
                DecimalPlaces = 0 : 2;
                Editable = false;
            }
            field(PackageCount_G; PackageCount_G)
            {
                Tooltip = 'Specifies the value of the Package Count field.';
                ApplicationArea = All;
                BlankZero = true;
                Caption = 'Package Count';
                Editable = false;
            }
            field("WarehouseShipmentHeader_GT.""Shipping Agent Code"" + '  ' + WarehouseShipmentHeader_GT.""Shipping Agent Name"""; WarehouseShipmentHeader_GT."Shipping Agent Code" + '  ' + WarehouseShipmentHeader_GT."Shipping Agent Name")
            {
                Tooltip = 'Specifies the value of the Shipping Agent field.';
                ApplicationArea = All;
                Caption = 'Shipment Agent';
                Editable = false;
            }
            field(GetTextQtyRemOfTotal2; GetTextQtyRemOfTotal)
            {
                Tooltip = 'Specifies the value of the Qty. packed / Total Qty field.';
                ApplicationArea = All;
                Caption = 'Qty. packed / Total Qty.';
                Editable = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(AllPStatistic_N)
            {
                ApplicationArea = All;
                Caption = '&Assigned Packages';
                Image = Statistics;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                ToolTip = 'Show all assigned Package';

                trigger OnAction()
                var
                    MDEPackages_LP: Page "MDE Packages";
                    PackageHeader_LT: Record "Package Header";
                begin
                    MDEPickWhseMgt_GC.ShowPackages(WarehouseShipmentHeader_GT."No.", '');
                end;
            }
            action("Package Lines")
            {
                ApplicationArea = All;
                Caption = 'Package Lines';
                Image = Statistics;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                ShortCutKey = 'F6';
                ToolTip = 'Show Package Lines';

                trigger OnAction()
                begin
                    MDEPickWhseMgt_GC.ShowPackageDetails(PackageHeader_GT."No.");
                end;
            }
        }
    }

    var
        PackageHeader_GT: Record "Package Header";
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        Customer_GT: Record Customer;
        ShippingUnit_GT: Record "Shipping Unit";
        MDEGeneralMgt_GC: Codeunit "MDE General Mgt.";
        MDEInformationMgt_GC: Codeunit "MDE Information Mgt.";
        MDEPickWhseMgt_GC: Codeunit "MDE Pick Whse. Mgt.";
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox;
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
        NodeID_G: Option GuidingButtonID,ResetButtonID,PutBoxID;
        DeactivateScan_G: Boolean;
        LocationCode_G: Code[10];
        ValueIsNotValidErr: Label '%1 %2 is not valid.';
        BinContentLbl: Label 'Bin';
        PackageCount_G: Integer;
        QtyTotalPacked_G: Decimal;
        QtyTotal_G: Decimal;
        TwoPlaceHolderLbl: Label '%1 / %2';

    local procedure CheckWhseEmployee()
    var
        Text001_L: Label 'One default location have to be assigned to user %1.';
        Text002_L: Label 'Location %1, User %2 are no employees assigned.';
    begin
    end;

    local procedure InitXpansionMDE()
    begin
        CurrPage.Xpansion.AddElement(
          Format(XpansionElements_G::PushButton),
          Format(NodeID_G::GuidingButtonID),
          '', // Parent
          'value:' + 'Paket' + ',width:100%');

        CurrPage.Xpansion.AddElement(
          Format(XpansionElements_G::PutBox),
          Format(NodeID_G::PutBoxID),
          '', // Parent
          'value:,title:' + MDEInformationMgt_GC.GetMDEScanTitle + ',icon:keyboard,theme:default,keypressevent:true,disabled:false,scanActive:true0');
    end;

    local procedure HandleXpansionMDE(NodeID_P: Text; EventName_P: Text; Value_P: Text)
    var
        HasError_L: Boolean;
    begin
        //bei Page öffnen wird auch das Event verwendet, und bei Init muss nix ausgeführt werden
        if EventName_P = 'init' then
            exit;

        case NodeID_P of
            Format(NodeID_G::GuidingButtonID):
                NodeID_G := NodeID_G::GuidingButtonID;
            Format(NodeID_G::ResetButtonID):
                NodeID_G := NodeID_G::ResetButtonID;
            Format(NodeID_G::PutBoxID):
                NodeID_G := NodeID_G::PutBoxID;
        end;

        case NodeID_G of
            NodeID_G::GuidingButtonID:
                StartNodeGuidingButtonID(Value_P);
            NodeID_G::PutBoxID:
                StartNodePutBoxID(EventName_P, Value_P, HasError_L);
        end;
        UpdateValues;
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.Xpansion.UpdateElement(
             Format(NodeID_G::PutBoxID),
             'init',
             'value:');
    end;

    local procedure PlaySound(XpansionAudio_P: Option " ",Hint,Success,Error,ErrorScan; Message_P: Text)
    begin
        case XpansionAudio_P of
            XpansionAudio_P::Error:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_P::Error));
            XpansionAudio_P::ErrorScan:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_P::ErrorScan));
            XpansionAudio_P::Hint:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_P::Hint));
            XpansionAudio_P::Success:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_G::Success));
            XpansionAudio_P::" ":
                ;
        end;
        Sleep(50); // Sound vollständig abspielen

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not MDEGeneralMgt_GC.ShowErrorText(Message_P);
        end;
    end;

    local procedure ActivateScan(Activate_P: Boolean)
    begin
        if Activate_P then begin
            DeactivateScan_G := not Activate_P;
            CurrPage.Xpansion.UpdateElement(
              Format(NodeID_G::PutBoxID),
              'keypressevent',
              'false')
        end else begin
            DeactivateScan_G := Activate_P;
            CurrPage.Xpansion.UpdateElement(
              Format(NodeID_G::PutBoxID),
              'keypressevent',
              'true');
        end;
    end;

    local procedure "###Node###"()
    begin
    end;

    local procedure StartNodeGuidingButtonID(Value_P: Text)
    begin
        Clear(Value_P);
        MDEGeneralMgt_GC.LookUpPackage(PackageHeader_GT, Value_P);
    end;

    local procedure StartNodePutBoxID(EventName_P: Text; Value_P: Text; var HasError_P: Boolean)
    begin
        if (not DeactivateScan_G) and (EventName_P in ['change', 'keypress']) then begin
            if Value_P <> '' then begin
                if not MDEGeneralMgt_GC.LookUpPackage(PackageHeader_GT, Value_P) then
                    PlaySound(XpansionAudio_G::ErrorScan, StrSubstNo(ValueIsNotValidErr, BinContentLbl, Value_P));
            end;
        end else begin
            PlaySound(XpansionAudio_G::Error, '');
        end;
    end;

    local procedure StartNodeToggleSwitch(Value_P: Text)
    begin
    end;

    local procedure StartNodeQuantityField(Value_P: Text)
    var
        DecimalBuffer_L: Decimal;
    begin
    end;

    local procedure UpdateValues()
    begin
        if PackageHeader_GT."No." = '' then begin
            Clear(WarehouseShipmentHeader_GT);
            Clear(Customer_GT);
            Clear(ShippingUnit_GT);
            exit;
        end;

        WarehouseShipmentHeader_GT.Get(PackageHeader_GT."Shipment No.");
        if PackageHeader_GT."Shipping Unit" <> '' then
            ShippingUnit_GT.Get(PackageHeader_GT."Shipping Unit");
        if WarehouseShipmentHeader_GT."Destination Type" = WarehouseShipmentHeader_GT."Destination Type"::Customer then
            Customer_GT.Get(WarehouseShipmentHeader_GT."Destination No.");

        PackageHeader_GT.CalcFields(Quantity);
        CalcValues;
    end;

    local procedure GetTextQtyRemOfTotal(): Text
    begin
        if (QtyTotalPacked_G + QtyTotal_G) = 0 then
            exit('')
        else
            exit(StrSubstNo(TwoPlaceHolderLbl, QtyTotalPacked_G, QtyTotal_G));
    end;

    local procedure CalcValues()
    var
        PackageLine_LT: Record "Package Line";
        PackageHeader_LT: Record "Package Header";
    begin
        if WarehouseShipmentHeader_GT."No." <> '' then begin
            WarehouseShipmentHeader_GT.CalcFields("Total Quantity Outstanding");
            QtyTotal_G := WarehouseShipmentHeader_GT."Total Quantity Outstanding";

            PackageLine_LT.Reset();
            PackageLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
            PackageLine_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            PackageLine_LT.CalcSums(Quantity);
            QtyTotalPacked_G := PackageLine_LT.Quantity;

            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            PackageCount_G := PackageHeader_LT.Count;
        end;
    end;
}

