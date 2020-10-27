/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407720 "MDE SKU Information"
{
    Caption = 'MDE SKU Information';
    Editable = false;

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
            field(ScannedValue_G; ScannedValue_G)
            {
                ApplicationArea = All;
                Caption = 'EAN';
                Importance = Promoted;
                Style = Strong;
                StyleExpr = TRUE;
                ToolTip = 'Specifies the current scan value.';
            }
            field("ItemVariant_GT.""Item No."""; ItemVariant_GT."Item No.")
            {
                ApplicationArea = All;
                Caption = 'Item No.';
                ToolTip = 'Specifies the Item No.';
            }
            field("Item_GT.Description"; Item_GT.Description)
            {
                ApplicationArea = All;
                Caption = 'Description';
                ToolTip = 'Specifies the Item Description.';
            }
            field("ItemVariant_GT.Colour"; ItemVariant_GT.Colour)
            {
                ApplicationArea = All;
                Caption = 'Colour';
                ToolTip = 'Specifies the Item Colour Code.';
            }
            field("ItemVariant_GT.""Size Run"""; ItemVariant_GT."Size Run")
            {
                ApplicationArea = All;
                Caption = 'Größengang';
                ToolTip = 'Specifies the size run from the Item.';
            }
            field("ItemVariant_GT.Size"; ItemVariant_GT.Size)
            {
                ApplicationArea = All;
                Caption = 'Size';
                ToolTip = 'Specifies the Size from Item.';
            }
            field(LocationCode_G; LocationCode_G)
            {
                ApplicationArea = All;
                Caption = 'Location Code';
                ToolTip = 'Specifies the Location for Inventory and Bin Content.';
            }
            field("Item_GT.Inventory"; Item_GT.Inventory)
            {
                ApplicationArea = All;
                Caption = 'Inventory';
                ToolTip = 'Specifies the inventory of SKU';
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(ShowBinContent)
            {
                ApplicationArea = All;
                Caption = 'Bins';
                Tooltip = 'Bins';
                Image = Bins;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Clear(MDEGeneralMgt_GC);
                    if not MDEGeneralMgt_GC.SKUInformationShowBinsFromItemVariant(ItemVariant_GT."Item No.", ItemVariant_GT.Code) then begin
                        MDEGeneralMgt_GC.ShowErrorText(GetLastErrorText);
                    end;
                end;
            }
            action(Picture)
            {
                ApplicationArea = All;
                Caption = 'Picture';
                Tooltip = 'Picture';
                Image = Picture;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    MDEPicturePreview_LP: Page "MDE Picture Preview";
                    Item_LT: Record Item;
                begin
                    MDEPicturePreview_LP.SetItem(Item_GT);
                    MDEPicturePreview_LP.RunModal();
                end;
            }
        }
    }

    var
        ItemVariant_GT: Record "Item Variant";
        Item_GT: Record Item;
        EAN_GT: Record EAN;
        WarehouseEmployee_GT: Record "Warehouse Employee";
        MDEInformationMgt_GC: Codeunit "MDE Information Mgt.";
        MDEGeneralMgt_GC: Codeunit "MDE General Mgt.";
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox;
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
        NodeID_G: Option GuidingButtonID,ResetButtonID,PutBoxID;
        ScannedValueIs_G: Option Error,"Whse.Document",Bin,EAN,Location,Quantity,Package;
        ErrorOption_G: Option "Ungültiger Wert","Fehler in CU",Lagerort;
        DeactivateScan_G: Boolean;
        ScannedValue_G: Code[20];
        LocationCode_G: Code[10];
        NoValidValueScannedErr: Label 'Invalid value scanned.';
        LocationMustBeChoosedErr: Label 'Select Location.';
        NoValidValueWasScannedErr: Label 'The value %1 is no valid %2.';

    local procedure InitXpansionMDE()
    var
        ReceiptBook_LTT: Record "Receipt Book" temporary;
        FashionSetup_LT: Record "Fashion Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        GeneralMDE_LC: Codeunit "MDE General Mgt.";
    begin
        CurrPage.Xpansion.AddElement(
          Format(XpansionElements_G::PushButton),
          Format(NodeID_G::GuidingButtonID),
          '', // Parent
          'value:' + 'Scanne/Erfasse Lagerort' + ',width:100%');

        CurrPage.Xpansion.AddElement(
          Format(XpansionElements_G::PutBox),
          Format(NodeID_G::PutBoxID),
          '', // Parent

          'value:,title:' + MDEInformationMgt_GC.GetMDEScanTitle + ',icon:keyboard,theme:default,keypressevent:true,disabled:false,scanActive:true'
          );
    end;

    local procedure HandleXpansionMDE(NodeID_P: Text; EventName_P: Text; Value_P: Text)
    var
        BinContent_LTT: Record "Bin Content" temporary;
        Location_LT: Record Location;
        HasError_L: Boolean;
        VariantType_L: Option Service,Product;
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

        case ErrorOption_G of
            ErrorOption_G::"Ungültiger Wert":
                Message_P := NoValidValueScannedErr;
            ErrorOption_G::Lagerort:
                Message_P := LocationMustBeChoosedErr;
        end;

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

    local procedure UpdatePutBox()
    begin
        CurrPage.Xpansion.UpdateElement(
          Format(NodeID_G::PutBoxID),
          'init',
          'title:Scanne/Erfasse Barcode');
    end;

    local procedure "###Node###"()
    begin
    end;

    local procedure StartNodeGuidingButtonID(Value_P: Text)
    begin
        Clear(Value_P);
        if MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_GT, Value_P) then begin
            LocationCode_G := WarehouseEmployee_GT."Location Code";
            UpdatePutBox;
        end;
    end;

    local procedure StartNodePutBoxID(EventName_P: Text; Value_P: Text; var HasError_P: Boolean)
    begin
        if (not DeactivateScan_G) and (EventName_P in ['change', 'keypress']) then begin
            if Value_P <> '' then begin
                HasError_P := StrLen(Value_P) > 20;
                if not HasError_P then
                    ScannedValueIs_G := MDEGeneralMgt_GC.WhatIsScanned(Value_P);

                if not (ScannedValueIs_G in [ScannedValueIs_G::EAN, ScannedValueIs_G::Location]) then begin
                    HasError_P := true;
                    ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                end;

                if not HasError_P then begin
                    case ScannedValueIs_G of
                        ScannedValueIs_G::Location:
                            ScanLocation(Value_P, HasError_P);
                        ScannedValueIs_G::EAN:
                            ScanEAN(Value_P, HasError_P);
                    end;
                end;
                if HasError_P then begin
                    ClearPutBox();
                    PlaySound(XpansionAudio_G::ErrorScan, StrSubstNo(NoValidValueWasScannedErr, Value_P, MDEInformationMgt_GC.GetEANCaption));
                end;
            end else begin
                PlaySound(XpansionAudio_G::Error, StrSubstNo(NoValidValueWasScannedErr, Value_P, MDEInformationMgt_GC.GetEANCaption));
            end;
            EAN_GT.CalcFields(Inventory);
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

    local procedure "###Scan###"()
    begin
    end;

    local procedure ScanLocation(Value_P: Text; var HasError_P: Boolean)
    var
        Location_LT: Record Location;
    begin
        if not Location_LT.Get(Value_P) then begin
            ErrorOption_G := ErrorOption_G::Lagerort;
            HasError_P := true;
        end else begin
            LocationCode_G := Value_P;
            ClearItemFields;
            UpdatePutBox;
        end;
    end;

    local procedure ScanEAN(Value_P: Text; var HasError_P: Boolean)
    begin
        if not HasError_P then begin
            if not MDEGeneralMgt_GC.GetItemVariantFromBarcode(Value_P, ItemVariant_GT) then begin
                HasError_P := true;
                Clear(Item_GT);
                Clear(ScannedValue_G);
            end else begin
                Item_GT.Get(ItemVariant_GT."Item No.");
                Item_GT.SetFilter("Location Filter", LocationCode_G);
                Item_GT.SetFilter("Variant Filter", ItemVariant_GT.Code);
                Item_GT.CalcFields(Inventory);
                ScannedValue_G := Value_P;
            end;
        end;
    end;

    local procedure ClearItemFields()
    begin
        Clear(Item_GT);
        Clear(ItemVariant_GT);
        Clear(EAN_GT);
    end;
}

