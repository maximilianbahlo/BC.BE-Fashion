namespace BeTerna.Fashion.Demo.Sales;

codeunit 5399163 "PurchOrder WhseRcpt Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // Container Type Codes
        ContainerType20FTTok: Label '20FT', Locked = true;
        ContainerType40FTTok: Label '40FT', Locked = true;
        ContainerType40HCTok: Label '40HC', Locked = true;
        ContainerTypeLCLTok: Label 'LCL', Locked = true;
        ContainerTypeReeferTok: Label 'REEFER', Locked = true;

        // Container Type Descriptions
        ContainerType20FTDescLbl: Label '20ft Standard Container';
        ContainerType40FTDescLbl: Label '40ft Standard Container';
        ContainerType40HCDescLbl: Label '40ft High Cube Container';
        ContainerTypeLCLDescLbl: Label 'Less than Container Load';
        ContainerTypeReeferDescLbl: Label 'Reefer Container';

        // Vendor Invoice Numbers
        VendInvNo001Tok: Label 'INV-2027-00145', Locked = true;
        VendInvNo002Tok: Label 'INV-2027-00287', Locked = true;
        VendInvNo003Tok: Label 'INV-2027-00391', Locked = true;
        VendInvNo004Tok: Label 'INV-2027-00412', Locked = true;
        VendInvNo005Tok: Label 'INV-2027-00533', Locked = true;
        VendInvNo006Tok: Label 'INV-2027-00654', Locked = true;
        VendInvNo007Tok: Label 'INV-2027-00789', Locked = true;
        VendInvNo008Tok: Label 'INV-2027-00821', Locked = true;
        VendInvNo009Tok: Label 'INV-2027-00955', Locked = true;
        VendInvNo010Tok: Label 'INV-2027-01023', Locked = true;
        VendInvNo011Tok: Label 'INV-2027-01134', Locked = true;
        VendInvNo012Tok: Label 'INV-2027-01256', Locked = true;
        VendInvNo013Tok: Label 'INV-2027-01378', Locked = true;
        VendInvNo014Tok: Label 'INV-2027-01490', Locked = true;
        VendInvNo015Tok: Label 'INV-2027-01512', Locked = true;
        VendInvNo016Tok: Label 'INV-2027-01645', Locked = true;

        // Vendor Shipment Numbers
        VendShipNo001Tok: Label '210115-MB1', Locked = true;
        VendShipNo002Tok: Label '210203-JR2', Locked = true;
        VendShipNo003Tok: Label '210308-LM3', Locked = true;
        VendShipNo004Tok: Label '210412-LG4', Locked = true;
        VendShipNo005Tok: Label '210520-SS5', Locked = true;
        VendShipNo006Tok: Label '210615-MB6', Locked = true;
        VendShipNo007Tok: Label '210722-JR7', Locked = true;
        VendShipNo008Tok: Label '210830-LM8', Locked = true;
        VendShipNo009Tok: Label '210918-LG9', Locked = true;
        VendShipNo010Tok: Label '211025-SS10', Locked = true;
        VendShipNo011Tok: Label '211102-MB11', Locked = true;
        VendShipNo012Tok: Label '211115-JR12', Locked = true;
        VendShipNo013Tok: Label '211208-LM13', Locked = true;
        VendShipNo014Tok: Label '211219-LG14', Locked = true;
        VendShipNo015Tok: Label '220110-SS15', Locked = true;
        VendShipNo016Tok: Label '220125-MB16', Locked = true;

        // Bill of Lading Numbers
        BolNo001Tok: Label 'BOL-SH-2027-001', Locked = true;
        BolNo002Tok: Label 'BOL-NB-2027-002', Locked = true;
        BolNo003Tok: Label 'BOL-HK-2027-003', Locked = true;
        BolNo004Tok: Label 'BOL-DB-2027-004', Locked = true;
        BolNo005Tok: Label 'BOL-RT-2027-005', Locked = true;
        BolNo006Tok: Label 'BOL-HH-2027-006', Locked = true;
        BolNo007Tok: Label 'BOL-IS-2027-007', Locked = true;
        BolNo008Tok: Label 'BOL-CH-2027-008', Locked = true;
        BolNo009Tok: Label 'BOL-SH-2027-009', Locked = true;
        BolNo010Tok: Label 'BOL-NB-2027-010', Locked = true;
        BolNo011Tok: Label 'BOL-HH-2027-011', Locked = true;
        BolNo012Tok: Label 'BOL-RT-2027-012', Locked = true;
        BolNo013Tok: Label 'BOL-DB-2027-013', Locked = true;
        BolNo014Tok: Label 'BOL-HK-2027-014', Locked = true;
        BolNo015Tok: Label 'BOL-SH-2027-015', Locked = true;
        BolNo016Tok: Label 'BOL-NB-2027-016', Locked = true;

        // Container Numbers
        ContNo001Tok: Label 'MSCU-2027-45821', Locked = true;
        ContNo002Tok: Label 'MSKU-2027-33412', Locked = true;
        ContNo003Tok: Label 'TCLU-2027-78956', Locked = true;
        ContNo004Tok: Label 'OOLU-2027-12389', Locked = true;
        ContNo005Tok: Label 'CMAU-2027-56741', Locked = true;
        ContNo006Tok: Label 'HLXU-2027-89023', Locked = true;
        ContNo007Tok: Label 'EISU-2027-34567', Locked = true;
        ContNo008Tok: Label 'MAEU-2027-67890', Locked = true;
        ContNo009Tok: Label 'MSCU-2027-11234', Locked = true;
        ContNo010Tok: Label 'TCLU-2027-99876', Locked = true;
        ContNo011Tok: Label 'MSKU-2027-22145', Locked = true;
        ContNo012Tok: Label 'OOLU-2027-44567', Locked = true;
        ContNo013Tok: Label 'CMAU-2027-66789', Locked = true;
        ContNo014Tok: Label 'HLXU-2027-88012', Locked = true;
        ContNo015Tok: Label 'EISU-2027-11456', Locked = true;
        ContNo016Tok: Label 'MAEU-2027-33678', Locked = true;

        // Customs Registration Numbers
        CustomsRegNo001Tok: Label 'DE/2027/IMP/00145', Locked = true;
        CustomsRegNo002Tok: Label 'DE/2027/IMP/00287', Locked = true;
        CustomsRegNo003Tok: Label 'DE/2027/IMP/00391', Locked = true;
        CustomsRegNo004Tok: Label 'DE/2027/IMP/00412', Locked = true;
        CustomsRegNo005Tok: Label 'DE/2027/IMP/00533', Locked = true;
        CustomsRegNo006Tok: Label 'DE/2027/IMP/00654', Locked = true;
        CustomsRegNo007Tok: Label 'DE/2027/IMP/00789', Locked = true;
        CustomsRegNo008Tok: Label 'DE/2027/IMP/00821', Locked = true;
        CustomsRegNo009Tok: Label 'DE/2027/IMP/00955', Locked = true;
        CustomsRegNo010Tok: Label 'DE/2027/IMP/01023', Locked = true;
        CustomsRegNo011Tok: Label 'DE/2027/IMP/01134', Locked = true;
        CustomsRegNo012Tok: Label 'DE/2027/IMP/01256', Locked = true;
        CustomsRegNo013Tok: Label 'AT/2027/IMP/01378', Locked = true;
        CustomsRegNo014Tok: Label 'AT/2027/IMP/01490', Locked = true;
        CustomsRegNo015Tok: Label 'DE/2027/IMP/01512', Locked = true;
        CustomsRegNo016Tok: Label 'DE/2027/IMP/01645', Locked = true;

    // Container Type Codes
    procedure GetContainerType20FTTok(): Code[20]
    begin
        exit(ContainerType20FTTok);
    end;

    procedure GetContainerType40FTTok(): Code[20]
    begin
        exit(ContainerType40FTTok);
    end;

    procedure GetContainerType40HCTok(): Code[20]
    begin
        exit(ContainerType40HCTok);
    end;

    procedure GetContainerTypeLCLTok(): Code[20]
    begin
        exit(ContainerTypeLCLTok);
    end;

    procedure GetContainerTypeReeferTok(): Code[20]
    begin
        exit(ContainerTypeReeferTok);
    end;

    // Container Type Descriptions
    procedure GetContainerType20FTDescLbl(): Text[50]
    begin
        exit(ContainerType20FTDescLbl);
    end;

    procedure GetContainerType40FTDescLbl(): Text[50]
    begin
        exit(ContainerType40FTDescLbl);
    end;

    procedure GetContainerType40HCDescLbl(): Text[50]
    begin
        exit(ContainerType40HCDescLbl);
    end;

    procedure GetContainerTypeLCLDescLbl(): Text[50]
    begin
        exit(ContainerTypeLCLDescLbl);
    end;

    procedure GetContainerTypeReeferDescLbl(): Text[50]
    begin
        exit(ContainerTypeReeferDescLbl);
    end;

    // Vendor Invoice Numbers
    procedure GetVendInvNo001Tok(): Code[35]
    begin
        exit(VendInvNo001Tok);
    end;

    procedure GetVendInvNo002Tok(): Code[35]
    begin
        exit(VendInvNo002Tok);
    end;

    procedure GetVendInvNo003Tok(): Code[35]
    begin
        exit(VendInvNo003Tok);
    end;

    procedure GetVendInvNo004Tok(): Code[35]
    begin
        exit(VendInvNo004Tok);
    end;

    procedure GetVendInvNo005Tok(): Code[35]
    begin
        exit(VendInvNo005Tok);
    end;

    procedure GetVendInvNo006Tok(): Code[35]
    begin
        exit(VendInvNo006Tok);
    end;

    procedure GetVendInvNo007Tok(): Code[35]
    begin
        exit(VendInvNo007Tok);
    end;

    procedure GetVendInvNo008Tok(): Code[35]
    begin
        exit(VendInvNo008Tok);
    end;

    procedure GetVendInvNo009Tok(): Code[35]
    begin
        exit(VendInvNo009Tok);
    end;

    procedure GetVendInvNo010Tok(): Code[35]
    begin
        exit(VendInvNo010Tok);
    end;

    procedure GetVendInvNo011Tok(): Code[35]
    begin
        exit(VendInvNo011Tok);
    end;

    procedure GetVendInvNo012Tok(): Code[35]
    begin
        exit(VendInvNo012Tok);
    end;

    procedure GetVendInvNo013Tok(): Code[35]
    begin
        exit(VendInvNo013Tok);
    end;

    procedure GetVendInvNo014Tok(): Code[35]
    begin
        exit(VendInvNo014Tok);
    end;

    procedure GetVendInvNo015Tok(): Code[35]
    begin
        exit(VendInvNo015Tok);
    end;

    procedure GetVendInvNo016Tok(): Code[35]
    begin
        exit(VendInvNo016Tok);
    end;

    // Vendor Shipment Numbers
    procedure GetVendShipNo001Tok(): Code[35]
    begin
        exit(VendShipNo001Tok);
    end;

    procedure GetVendShipNo002Tok(): Code[35]
    begin
        exit(VendShipNo002Tok);
    end;

    procedure GetVendShipNo003Tok(): Code[35]
    begin
        exit(VendShipNo003Tok);
    end;

    procedure GetVendShipNo004Tok(): Code[35]
    begin
        exit(VendShipNo004Tok);
    end;

    procedure GetVendShipNo005Tok(): Code[35]
    begin
        exit(VendShipNo005Tok);
    end;

    procedure GetVendShipNo006Tok(): Code[35]
    begin
        exit(VendShipNo006Tok);
    end;

    procedure GetVendShipNo007Tok(): Code[35]
    begin
        exit(VendShipNo007Tok);
    end;

    procedure GetVendShipNo008Tok(): Code[35]
    begin
        exit(VendShipNo008Tok);
    end;

    procedure GetVendShipNo009Tok(): Code[35]
    begin
        exit(VendShipNo009Tok);
    end;

    procedure GetVendShipNo010Tok(): Code[35]
    begin
        exit(VendShipNo010Tok);
    end;

    procedure GetVendShipNo011Tok(): Code[35]
    begin
        exit(VendShipNo011Tok);
    end;

    procedure GetVendShipNo012Tok(): Code[35]
    begin
        exit(VendShipNo012Tok);
    end;

    procedure GetVendShipNo013Tok(): Code[35]
    begin
        exit(VendShipNo013Tok);
    end;

    procedure GetVendShipNo014Tok(): Code[35]
    begin
        exit(VendShipNo014Tok);
    end;

    procedure GetVendShipNo015Tok(): Code[35]
    begin
        exit(VendShipNo015Tok);
    end;

    procedure GetVendShipNo016Tok(): Code[35]
    begin
        exit(VendShipNo016Tok);
    end;

    // Bill of Lading Numbers
    procedure GetBolNo001Tok(): Code[20]
    begin
        exit(BolNo001Tok);
    end;

    procedure GetBolNo002Tok(): Code[20]
    begin
        exit(BolNo002Tok);
    end;

    procedure GetBolNo003Tok(): Code[20]
    begin
        exit(BolNo003Tok);
    end;

    procedure GetBolNo004Tok(): Code[20]
    begin
        exit(BolNo004Tok);
    end;

    procedure GetBolNo005Tok(): Code[20]
    begin
        exit(BolNo005Tok);
    end;

    procedure GetBolNo006Tok(): Code[20]
    begin
        exit(BolNo006Tok);
    end;

    procedure GetBolNo007Tok(): Code[20]
    begin
        exit(BolNo007Tok);
    end;

    procedure GetBolNo008Tok(): Code[20]
    begin
        exit(BolNo008Tok);
    end;

    procedure GetBolNo009Tok(): Code[20]
    begin
        exit(BolNo009Tok);
    end;

    procedure GetBolNo010Tok(): Code[20]
    begin
        exit(BolNo010Tok);
    end;

    procedure GetBolNo011Tok(): Code[20]
    begin
        exit(BolNo011Tok);
    end;

    procedure GetBolNo012Tok(): Code[20]
    begin
        exit(BolNo012Tok);
    end;

    procedure GetBolNo013Tok(): Code[20]
    begin
        exit(BolNo013Tok);
    end;

    procedure GetBolNo014Tok(): Code[20]
    begin
        exit(BolNo014Tok);
    end;

    procedure GetBolNo015Tok(): Code[20]
    begin
        exit(BolNo015Tok);
    end;

    procedure GetBolNo016Tok(): Code[20]
    begin
        exit(BolNo016Tok);
    end;

    // Container Numbers
    procedure GetContNo001Tok(): Code[20]
    begin
        exit(ContNo001Tok);
    end;

    procedure GetContNo002Tok(): Code[20]
    begin
        exit(ContNo002Tok);
    end;

    procedure GetContNo003Tok(): Code[20]
    begin
        exit(ContNo003Tok);
    end;

    procedure GetContNo004Tok(): Code[20]
    begin
        exit(ContNo004Tok);
    end;

    procedure GetContNo005Tok(): Code[20]
    begin
        exit(ContNo005Tok);
    end;

    procedure GetContNo006Tok(): Code[20]
    begin
        exit(ContNo006Tok);
    end;

    procedure GetContNo007Tok(): Code[20]
    begin
        exit(ContNo007Tok);
    end;

    procedure GetContNo008Tok(): Code[20]
    begin
        exit(ContNo008Tok);
    end;

    procedure GetContNo009Tok(): Code[20]
    begin
        exit(ContNo009Tok);
    end;

    procedure GetContNo010Tok(): Code[20]
    begin
        exit(ContNo010Tok);
    end;

    procedure GetContNo011Tok(): Code[20]
    begin
        exit(ContNo011Tok);
    end;

    procedure GetContNo012Tok(): Code[20]
    begin
        exit(ContNo012Tok);
    end;

    procedure GetContNo013Tok(): Code[20]
    begin
        exit(ContNo013Tok);
    end;

    procedure GetContNo014Tok(): Code[20]
    begin
        exit(ContNo014Tok);
    end;

    procedure GetContNo015Tok(): Code[20]
    begin
        exit(ContNo015Tok);
    end;

    procedure GetContNo016Tok(): Code[20]
    begin
        exit(ContNo016Tok);
    end;

    // Customs Registration Numbers
    procedure GetCustomsRegNo001Tok(): Text[30]
    begin
        exit(CustomsRegNo001Tok);
    end;

    procedure GetCustomsRegNo002Tok(): Text[30]
    begin
        exit(CustomsRegNo002Tok);
    end;

    procedure GetCustomsRegNo003Tok(): Text[30]
    begin
        exit(CustomsRegNo003Tok);
    end;

    procedure GetCustomsRegNo004Tok(): Text[30]
    begin
        exit(CustomsRegNo004Tok);
    end;

    procedure GetCustomsRegNo005Tok(): Text[30]
    begin
        exit(CustomsRegNo005Tok);
    end;

    procedure GetCustomsRegNo006Tok(): Text[30]
    begin
        exit(CustomsRegNo006Tok);
    end;

    procedure GetCustomsRegNo007Tok(): Text[30]
    begin
        exit(CustomsRegNo007Tok);
    end;

    procedure GetCustomsRegNo008Tok(): Text[30]
    begin
        exit(CustomsRegNo008Tok);
    end;

    procedure GetCustomsRegNo009Tok(): Text[30]
    begin
        exit(CustomsRegNo009Tok);
    end;

    procedure GetCustomsRegNo010Tok(): Text[30]
    begin
        exit(CustomsRegNo010Tok);
    end;

    procedure GetCustomsRegNo011Tok(): Text[30]
    begin
        exit(CustomsRegNo011Tok);
    end;

    procedure GetCustomsRegNo012Tok(): Text[30]
    begin
        exit(CustomsRegNo012Tok);
    end;

    procedure GetCustomsRegNo013Tok(): Text[30]
    begin
        exit(CustomsRegNo013Tok);
    end;

    procedure GetCustomsRegNo014Tok(): Text[30]
    begin
        exit(CustomsRegNo014Tok);
    end;

    procedure GetCustomsRegNo015Tok(): Text[30]
    begin
        exit(CustomsRegNo015Tok);
    end;

    procedure GetCustomsRegNo016Tok(): Text[30]
    begin
        exit(CustomsRegNo016Tok);
    end;
}
