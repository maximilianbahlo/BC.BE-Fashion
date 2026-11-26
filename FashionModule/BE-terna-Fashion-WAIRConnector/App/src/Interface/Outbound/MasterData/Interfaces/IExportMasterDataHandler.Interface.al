namespace BeTerna.Fashion.WAIRConnector;

interface "IExport Master Data Handler"
{
    Access = Public;

    /// <summary>
    /// Sends the brands data to WAIR. If FullLoad is true, all brands will be sent. Otherwise, only the brands that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    procedure ExportBrands(FullLoad: Boolean)

    /// <summary>
    /// Sends the Fashion item hierarchy data to WAIR. If FullLoad is true, all merchandise categories will be sent. Otherwise, only the merchandise categories that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    procedure ExportMerchandiseCategories(FullLoad: Boolean)

    /// <summary>
    /// Sends the collection data to WAIR. If FullLoad is true, all collections will be sent. Otherwise, only the collections that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    procedure ExportCollections(FullLoad: Boolean)

    /// <summary>
    /// Sends the color data to WAIR. If FullLoad is true, all colors will be sent. Otherwise, only the colors that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    procedure ExportColors(FullLoad: Boolean)

    /// <summary>
    /// Sends the units of measure data to WAIR. If FullLoad is true, all units of measure will be sent. Otherwise, only the units of measure that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    procedure ExportUnitsOfMeasure(FullLoad: Boolean)

    /// <summary>
    /// Sends the materials data to WAIR. If FullLoad is true, all materials will be sent. Otherwise, only the materials that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    procedure ExportMaterials(FullLoad: Boolean)

    /// <summary>
    /// Sends the seasons data to WAIR. If FullLoad is true, all seasons will be sent. Otherwise, only the seasons that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    procedure ExportSeasons(FullLoad: Boolean)

    /// <summary>
    /// Sends the sizes data to WAIR. If FullLoad is true, all sizes will be sent. Otherwise, only the sizes that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    procedure ExportSizes(FullLoad: Boolean)

    /// <summary>
    /// Sends the themes data to WAIR. If FullLoad is true, all themes will be sent. Otherwise, only the themes that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    [RequiredPending('Reintroduced ExportThemes in 29.1 - Will become mandatory in 32.0', '29.1')]
    procedure ExportThemes(FullLoad: Boolean)
    begin
        FullLoad := false;
    end;

    /// <summary>
    /// Sends the item master data to WAIR. If FullLoad is true, all items will be sent. Otherwise, only the items that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    procedure ExportItems(FullLoad: Boolean)

    /// <summary>
    /// Sends the stock targets data (keep in stock qties.) to WAIR. If FullLoad is true, all stock targets will be sent. Otherwise, only the stock targets that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    procedure ExportStockTargets(FullLoad: Boolean)

    /// <summary>
    /// Sends the locations to WAIR. If FullLoad is true, all locations will be sent. Otherwise, only the locations that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    procedure ExportLocations(FullLoad: Boolean);

    /// <summary>
    /// Sends the images to WAIR. If FullLoad is true, all images will be sent. Otherwise, only the images that have been created or modified since the last export will be sent.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full load or only export delta data.</param>
    /// <param name="SendUrl">Indicates whether to send the URL of the images instead of the images themselves in Base64 format.</param>
    procedure ExportImages(FullLoad: Boolean; SendUrl: Boolean);
}