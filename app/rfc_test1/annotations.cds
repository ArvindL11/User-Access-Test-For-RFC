using RFCTest as service from '../../srv/service';
annotate service.InputParams with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'Id',
                Value : Id,
            },
            {
                $Type : 'UI.DataField',
                Label : 'cnItem',
                Value : cnItem,
            },
            {
                $Type : 'UI.DataField',
                Label : 'salesCon',
                Value : salesCon,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Id',
            Value : Id,
        },
        {
            $Type : 'UI.DataField',
            Label : 'cnItem',
            Value : cnItem,
        },
        {
            $Type : 'UI.DataField',
            Label : 'salesCon',
            Value : salesCon,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'RFCTest.EntityContainer/getContractDetails',
            Label : 'getContractDetails',
        },
    ],
);

