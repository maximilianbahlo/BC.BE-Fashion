namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Item;
using Microsoft.Sales.Customer;

codeunit 5399177 "Add VAS"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Value Added Serv. Ass." = ri,
        tabledata "BET FN Value Added Serv. Group" = ri,
        tabledata "BET FN Value Added Serv.GrLine" = ri,
        tabledata "BET FN Value Added Service" = ri,
        tabledata Customer = rm,
        tabledata Item = r;

    var
        VASGlobal: Record "BET FN Value Added Service";
        VASGroupGlobal: Record "BET FN Value Added Serv. Group";
        VASGroupCombinedGlobal: Record "BET FN Value Added Serv.GrLine";
        CustomerGlobal: Record Customer;
        ItemGlobal: Record Item;
        VASLabels: Codeunit "VAS Labels";
        FashionCustomer: Codeunit "Create Fashion Customer";
        FashionItem: Codeunit "Create Fashion Item";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        // Minimal: VAS needed for item and customer combinations
        Create_Deburr_VAS();
        Create_AttachDeliveryNoteOutside_VAS();
        Create_AttachCustomerSpecificPalletLabel_VAS();
        Create_AttachCustomerOwnedAdhesiveLabel_VAS();
        Create_AttachSecurityLabels_VAS();
        Create_AttachPrices_VAS();
        Create_IndividualPackaging_VAS();

        // Minimal: customer VAS group combination
        Create_Customer_VAS_Group();
        Create_Customer_VAS_Group_Lines();

        //Add customer VAS assignments
        Add_VAS_to_Customer_VAS01();
        Add_VAS_to_Customer_VASG01();

        //Add Item VAS assignments
        Add_VAS_for_SkirtSapporoVAS();
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        // Extended: remaining VAS
        Create_UseSewnInLabel_VAS();
        Create_AttachPackingSlipOutside_VAS();
        Create_NotifyCustomerRecipient_VAS();
        Create_SkuOnlyPackaging_VAS();
        Create_AttachDispatchNoteToEachPackage_VAS();
        Create_RemoveOwnLabels_VAS();
        Create_ShipHangingOnly_VAS();
        Create_ShipLyingOnly_VAS();
        Create_CutProtection_VAS();
        Create_BioPolybag_VAS();

        // Extended: remaining VAS groups
        Create_Base_VAS_Group();
        Create_Premium_VAS_Group();
        Create_Label_VAS_Group();
        Create_Shipping_VAS_Group();

        // Extended: remaining VAS group combinations
        Create_Base_VAS_Group_Lines();
        Create_Premium_VAS_Group_Lines();
        Create_Label_VAS_Group_Lines();
        Create_Shipping_VAS_Group_Lines();
    end;

    local procedure Create_UseSewnInLabel_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASB001Tok(), VASLabels.GetUseSewnInLabelLbl(), VASGlobal."Applies-To"::Document);
        exit(VASGlobal.Code);
    end;

    local procedure Create_AttachPackingSlipOutside_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASB002Tok(), VASLabels.GetAttachPackingSlipOutsideLbl(), VASGlobal."Applies-To"::Document);
        exit(VASGlobal.Code);
    end;

    local procedure Create_AttachDeliveryNoteOutside_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASB003Tok(), VASLabels.GetAttachDeliveryNoteOutsideLbl(), VASGlobal."Applies-To"::Document);
        exit(VASGlobal.Code);
    end;

    local procedure Create_NotifyCustomerRecipient_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASB004Tok(), VASLabels.GetNotifyCustomerRecipientLbl(), VASGlobal."Applies-To"::Document);
        exit(VASGlobal.Code);
    end;

    local procedure Create_AttachCustomerSpecificPalletLabel_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASB005Tok(), VASLabels.GetAttachCustomerSpecificPalletLabelLbl(), VASGlobal."Applies-To"::Document);
        exit(VASGlobal.Code);
    end;

    local procedure Create_SkuOnlyPackaging_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASB006Tok(), VASLabels.GetSkuOnlyPackagingLbl(), VASGlobal."Applies-To"::Document);
        exit(VASGlobal.Code);
    end;

    local procedure Create_AttachDispatchNoteToEachPackage_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASB007Tok(), VASLabels.GetAttachDispatchNoteToEachPackageLbl(), VASGlobal."Applies-To"::Document);
        exit(VASGlobal.Code);
    end;

    local procedure Create_Deburr_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASP001Tok(), VASLabels.GetDeburrLbl(), VASGlobal."Applies-To"::Position);
        exit(VASGlobal.Code);
    end;

    local procedure Create_RemoveOwnLabels_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASP002Tok(), VASLabels.GetRemoveOwnLabelsLbl(), VASGlobal."Applies-To"::Position);
        exit(VASGlobal.Code);
    end;

    local procedure Create_AttachCustomerOwnedAdhesiveLabel_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASP003Tok(), VASLabels.GetAttachCustomerOwnedAdhesiveLabelLbl(), VASGlobal."Applies-To"::Position);
        exit(VASGlobal.Code);
    end;

    local procedure Create_AttachSecurityLabels_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASP004Tok(), VASLabels.GetAttachSecurityLabelsLbl(), VASGlobal."Applies-To"::Position);
        exit(VASGlobal.Code);
    end;

    local procedure Create_AttachPrices_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASP005Tok(), VASLabels.GetAttachPricesLbl(), VASGlobal."Applies-To"::Position);
        exit(VASGlobal.Code);
    end;

    local procedure Create_IndividualPackaging_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASP006Tok(), VASLabels.GetIndividualPackagingLbl(), VASGlobal."Applies-To"::Position);
        exit(VASGlobal.Code);
    end;

    local procedure Create_ShipHangingOnly_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASP007Tok(), VASLabels.GetShipHangingOnlyLbl(), VASGlobal."Applies-To"::Position);
        exit(VASGlobal.Code);
    end;

    local procedure Create_ShipLyingOnly_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASP008Tok(), VASLabels.GetShipLyingOnlyLbl(), VASGlobal."Applies-To"::Position);
        exit(VASGlobal.Code);
    end;

    local procedure Create_CutProtection_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASP009Tok(), VASLabels.GetCutProtectionLbl(), VASGlobal."Applies-To"::Position);
        exit(VASGlobal.Code);
    end;

    local procedure Create_BioPolybag_VAS(): Code[20]
    begin
        Clear(VASGlobal);
        CreateVAS(VASGlobal, VASLabels.GetVASP010Tok(), VASLabels.GetBioPolybagLbl(), VASGlobal."Applies-To"::Position);
        exit(VASGlobal.Code);
    end;

    //VAS Groups
    local procedure Create_Base_VAS_Group(): Code[20]
    begin
        Clear(VASGroupGlobal);
        CreateVASGroup(VASGroupGlobal, VASLabels.GetVASGroupBaseTok(), VASLabels.GetBasePackageValueAddedServiceGroupLbl());
        exit(VASGroupGlobal.Code);
    end;

    local procedure Create_Premium_VAS_Group(): Code[20]
    begin
        Clear(VASGroupGlobal);
        CreateVASGroup(VASGroupGlobal, VASLabels.GetVASGroupPremiumTok(), VASLabels.GetPremiumPackageValueAddedServiceGroupLbl());
        exit(VASGroupGlobal.Code);
    end;

    local procedure Create_Label_VAS_Group(): Code[20]
    begin
        Clear(VASGroupGlobal);
        CreateVASGroup(VASGroupGlobal, VASLabels.GetVASGroupLabelTok(), VASLabels.GetLabelValueAddedServiceGroupLbl());
        exit(VASGroupGlobal.Code);
    end;

    local procedure Create_Shipping_VAS_Group(): Code[20]
    begin
        Clear(VASGroupGlobal);
        CreateVASGroup(VASGroupGlobal, VASLabels.GetVASGroupShippingTok(), VASLabels.GetShippingTasksValueAddedServiceGroupLbl());
        exit(VASGroupGlobal.Code);
    end;

    local procedure Create_Customer_VAS_Group(): Code[20]
    begin
        Clear(VASGroupGlobal);
        CreateVASGroup(VASGroupGlobal, VASLabels.GetVASGroupCustomerTok(), VASLabels.GetCustomerValueAddedServiceGroupLbl());
        exit(VASGroupGlobal.Code);
    end;

    //VAS Group Lines
    local procedure Create_Base_VAS_Group_Lines() Result: Dictionary of [Code[20], List of [Code[20]]]
    var
        VASCodeList: List of [Code[20]];
    begin
        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Base_VAS_Group(), Create_AttachDeliveryNoteOutside_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Base_VAS_Group(), Create_RemoveOwnLabels_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Result.Add(VASGroupCombinedGlobal."VAS Group Code", VASCodeList);
    end;

    local procedure Create_Premium_VAS_Group_Lines() Result: Dictionary of [Code[20], List of [Code[20]]]
    var
        VASCodeList: List of [Code[20]];
    begin
        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Premium_VAS_Group(), Create_AttachDeliveryNoteOutside_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Premium_VAS_Group(), Create_NotifyCustomerRecipient_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Premium_VAS_Group(), Create_AttachDispatchNoteToEachPackage_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Premium_VAS_Group(), Create_RemoveOwnLabels_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Premium_VAS_Group(), Create_CutProtection_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Premium_VAS_Group(), Create_BioPolybag_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Result.Add(VASGroupCombinedGlobal."VAS Group Code", VASCodeList);
    end;

    local procedure Create_Label_VAS_Group_Lines() Result: Dictionary of [Code[20], List of [Code[20]]]
    var
        VASCodeList: List of [Code[20]];
    begin
        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Label_VAS_Group(), Create_RemoveOwnLabels_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Label_VAS_Group(), Create_AttachCustomerOwnedAdhesiveLabel_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Label_VAS_Group(), Create_AttachSecurityLabels_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Result.Add(VASGroupCombinedGlobal."VAS Group Code", VASCodeList);
    end;

    local procedure Create_Shipping_VAS_Group_Lines() Result: Dictionary of [Code[20], List of [Code[20]]]
    var
        VASCodeList: List of [Code[20]];
    begin
        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Shipping_VAS_Group(), Create_NotifyCustomerRecipient_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Shipping_VAS_Group(), Create_AttachCustomerSpecificPalletLabel_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Shipping_VAS_Group(), Create_SkuOnlyPackaging_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Result.Add(VASGroupCombinedGlobal."VAS Group Code", VASCodeList);
    end;

    local procedure Create_Customer_VAS_Group_Lines() Result: Dictionary of [Code[20], List of [Code[20]]]
    var
        VASCodeList: List of [Code[20]];

    begin
        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Customer_VAS_Group(), Create_AttachCustomerSpecificPalletLabel_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Customer_VAS_Group(), Create_AttachCustomerOwnedAdhesiveLabel_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Customer_VAS_Group(), Create_AttachSecurityLabels_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Clear(VASGroupCombinedGlobal);
        CreateVASGroupLine(VASGroupCombinedGlobal, Create_Customer_VAS_Group(), Create_AttachPrices_VAS());
        VASCodeList.Add(VASGroupCombinedGlobal."Value Added Service Code");

        Result.Add(VASGroupCombinedGlobal."VAS Group Code", VASCodeList);
    end;

    local procedure Add_VAS_to_Customer_VAS01()
    begin
        Clear(CustomerGlobal);
        CreateVASCustomer(CustomerGlobal, FashionCustomer.CreateCustomerVAS01(), '');
    end;

    local procedure Add_VAS_to_Customer_VASG01()
    begin
        Clear(CustomerGlobal);
        CreateVASCustomer(CustomerGlobal, FashionCustomer.CreateCustomerVASG01(), Create_Customer_VAS_Group());
    end;

    local procedure Add_VAS_for_SkirtSapporoVAS() Result: Dictionary of [Code[20], List of [Code[20]]]
    var
        VASCodeList: List of [Code[20]];
    begin
        Clear(ItemGlobal);
        CreateVASItem(ItemGlobal, FashionItem.CreateRockSapporo_With_VAS(), Create_Deburr_VAS());
        VASCodeList.Add(Create_Deburr_VAS());

        Clear(ItemGlobal);
        CreateVASItem(ItemGlobal, FashionItem.CreateRockSapporo_With_VAS(), Create_IndividualPackaging_VAS());
        VASCodeList.Add(Create_IndividualPackaging_VAS());

        Result.Add(FashionItem.CreateRockSapporo_With_VAS(), VASCodeList);
    end;

    procedure CreateVAS(var BETFNVAS: Record "BET FN Value Added Service"; VASCode: Code[20]; VASDescription: Text[100]; VASAppliesTo: Enum "BET FN VAS Applies To")
    begin
        if not BETFNVAS.Get(VASCode) then begin
            BETFNVAS.Init();
            BETFNVAS.Validate("Code", VASCode);
            BETFNVAS.Validate(Description, VASDescription);
            BETFNVAS.Validate("Applies-To", VASAppliesTo);
            BETFNVAS.Insert(false);
        end;
    end;

    procedure CreateVASGroup(var BETFNVASGroup: Record "BET FN Value Added Serv. Group"; VASGroupCode: Code[20]; VASGroupDescription: Text[100])
    begin
        if not BETFNVASGroup.Get(VASGroupCode) then begin
            BETFNVASGroup.Init();
            BETFNVASGroup.Validate("Code", VASGroupCode);
            BETFNVASGroup.Validate(Description, VASGroupDescription);
            BETFNVASGroup.Insert(false);
        end;
    end;

    local procedure CreateVASGroupLine(var VASGroupCombined: Record "BET FN Value Added Serv.GrLine"; VASGroupCode: Code[20]; VASCode: Code[20])
    begin
        if VASGroupCombined.Get(VASGroupCode, VASCode) then
            exit;

        VASGroupCombined.Init();
        VASGroupCombined.Validate("VAS Group Code", VASGroupCode);
        VASGroupCombined.Validate("Value Added Service Code", VASCode);
        VASGroupCombined.Insert(true);
    end;

    local procedure CreateVASCustomer(var Customer: Record Customer; CustomerNo: Code[20]; VASGroupCode: Code[20])
    begin
        if not Customer.Get(CustomerNo) then
            exit;

        if VASGroupCode <> '' then begin
            if Customer."BET FN Value Added ServGr. Cod" <> VASGroupCode then begin
                Customer.Validate("BET FN Value Added ServGr. Cod", VASGroupCode);
                Customer.Modify(true);
            end;
            exit;
        end;

        CreateVASCustomerAssignment(Customer, Create_AttachDeliveryNoteOutside_VAS());
        CreateVASCustomerAssignment(Customer, Create_AttachCustomerOwnedAdhesiveLabel_VAS());
    end;

    local procedure CreateVASCustomerAssignment(Customer: Record Customer; VASCode: Code[20])
    var
        VASAssigned: Record "BET FN Value Added Serv. Ass.";
        CustomerRecordRef: RecordRef;
    begin
        VASAssigned.SetRange("Source Table", Database::Customer);
        VASAssigned.SetRange("Source SystemId", Customer.SystemId);
        VASAssigned.SetRange("Value Added Service Code", VASCode);
        VASAssigned.SetRange("Master Data", true);
        if not VASAssigned.IsEmpty() then
            exit;

        CustomerRecordRef.GetTable(Customer);

        VASAssigned.Init();
        VASAssigned.SetSource(CustomerRecordRef, true);
        VASAssigned.Validate("Value Added Service Code", VASCode);
        VASAssigned.Insert(true);
    end;

    local procedure CreateVASItem(var Item: Record Item; ItemNo: Code[20]; VASCode: Code[20])
    var
        VASAssigned: Record "BET FN Value Added Serv. Ass.";
        ItemRecordRef: RecordRef;
    begin
        if not Item.Get(ItemNo) then
            exit;

        VASAssigned.SetRange("Source Table", Database::Item);
        VASAssigned.SetRange("Source SystemId", Item.SystemId);
        VASAssigned.SetRange("Value Added Service Code", VASCode);
        VASAssigned.SetRange("Master Data", true);

        if not VASAssigned.IsEmpty() then
            exit;

        ItemRecordRef.GetTable(Item);

        VASAssigned.Init();
        VASAssigned.SetSource(ItemRecordRef, true);
        VASAssigned.Validate("Value Added Service Code", VASCode);
        VASAssigned.Insert(true);
    end;
}