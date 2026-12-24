extension PKITS.Policy {
    static let cases: [Case] = [
        Case(number: "4.8.1", isValid: true, path: ["GoodCACert", "ValidCertificatePathTest1EE"], requiresExplicitPolicy: true, policies: [1]),
        Case(number: "4.8.1", isValid: true, path: ["GoodCACert", "ValidCertificatePathTest1EE"], acceptable: [1], requiresExplicitPolicy: true, policies: [1]),
        Case(number: "4.8.1", isValid: false, path: ["GoodCACert", "ValidCertificatePathTest1EE"], acceptable: [2], requiresExplicitPolicy: true),
        Case(number: "4.8.1", isValid: true, path: ["GoodCACert", "ValidCertificatePathTest1EE"], acceptable: [1, 2], requiresExplicitPolicy: true, policies: [1]),
        Case(number: "4.8.2", isValid: true, path: ["NoPoliciesCACert", "AllCertificatesNoPoliciesTest2EE"], policies: []),
        Case(number: "4.8.2", isValid: false, path: ["NoPoliciesCACert", "AllCertificatesNoPoliciesTest2EE"], requiresExplicitPolicy: true),
        Case(number: "4.8.3", isValid: true, path: ["GoodCACert", "PoliciesP2subCACert", "DifferentPoliciesTest3EE"], policies: []),
        Case(number: "4.8.3", isValid: false, path: ["GoodCACert", "PoliciesP2subCACert", "DifferentPoliciesTest3EE"], requiresExplicitPolicy: true),
        Case(number: "4.8.3", isValid: false, path: ["GoodCACert", "PoliciesP2subCACert", "DifferentPoliciesTest3EE"], acceptable: [1, 2], requiresExplicitPolicy: true),
        Case(number: "4.8.4", isValid: false, path: ["GoodCACert", "GoodsubCACert", "DifferentPoliciesTest4EE"]),
        Case(number: "4.8.5", isValid: false, path: ["GoodCACert", "PoliciesP2subCA2Cert", "DifferentPoliciesTest5EE"]),
        Case(number: "4.8.6", isValid: true, path: ["PoliciesP1234CACert", "PoliciesP1234subCAP123Cert", "PoliciesP1234subsubCAP123P12Cert", "OverlappingPoliciesTest6EE"], policies: [1]),
        Case(
            number: "4.8.6",
            isValid: true,
            path: ["PoliciesP1234CACert", "PoliciesP1234subCAP123Cert", "PoliciesP1234subsubCAP123P12Cert", "OverlappingPoliciesTest6EE"],
            acceptable: [1],
            policies: [1]
        ),
        Case(number: "4.8.6", isValid: false, path: ["PoliciesP1234CACert", "PoliciesP1234subCAP123Cert", "PoliciesP1234subsubCAP123P12Cert", "OverlappingPoliciesTest6EE"], acceptable: [2]),
        Case(number: "4.8.7", isValid: false, path: ["PoliciesP123CACert", "PoliciesP123subCAP12Cert", "PoliciesP123subsubCAP12P1Cert", "DifferentPoliciesTest7EE"]),
        Case(number: "4.8.8", isValid: false, path: ["PoliciesP12CACert", "PoliciesP12subCAP1Cert", "PoliciesP12subsubCAP1P2Cert", "DifferentPoliciesTest8EE"]),
        Case(
            number: "4.8.9",
            isValid: false,
            path: ["PoliciesP123CACert", "PoliciesP123subCAP12Cert", "PoliciesP123subsubCAP12P2Cert", "PoliciesP123subsubsubCAP12P2P1Cert", "DifferentPoliciesTest9EE"]
        ),
        Case(number: "4.8.10", isValid: true, path: ["PoliciesP12CACert", "AllCertificatesSamePoliciesTest10EE"], policies: [1, 2]),
        Case(number: "4.8.10", isValid: true, path: ["PoliciesP12CACert", "AllCertificatesSamePoliciesTest10EE"], acceptable: [1], policies: [1]),
        Case(number: "4.8.10", isValid: true, path: ["PoliciesP12CACert", "AllCertificatesSamePoliciesTest10EE"], acceptable: [2], policies: [2]),
        Case(number: "4.8.11", isValid: true, path: ["anyPolicyCACert", "AllCertificatesanyPolicyTest11EE"], policies: [0]),
        Case(number: "4.8.11", isValid: true, path: ["anyPolicyCACert", "AllCertificatesanyPolicyTest11EE"], acceptable: [1], policies: [1]),
        Case(number: "4.8.12", isValid: false, path: ["PoliciesP3CACert", "DifferentPoliciesTest12EE"]),
        Case(number: "4.8.13", isValid: true, path: ["PoliciesP123CACert", "AllCertificatesSamePoliciesTest13EE"], acceptable: [1], policies: [1]),
        Case(number: "4.8.13", isValid: true, path: ["PoliciesP123CACert", "AllCertificatesSamePoliciesTest13EE"], acceptable: [2], policies: [2]),
        Case(number: "4.8.13", isValid: true, path: ["PoliciesP123CACert", "AllCertificatesSamePoliciesTest13EE"], acceptable: [3], policies: [3]),
        Case(number: "4.8.14", isValid: true, path: ["anyPolicyCACert", "AnyPolicyTest14EE"], acceptable: [1], policies: [1]),
        Case(number: "4.8.14", isValid: false, path: ["anyPolicyCACert", "AnyPolicyTest14EE"], acceptable: [2]),
        Case(number: "4.8.15", isValid: true, path: ["UserNoticeQualifierTest15EE"], policies: [1]),
        Case(number: "4.8.16", isValid: true, path: ["GoodCACert", "UserNoticeQualifierTest16EE"], policies: [1]),
        Case(number: "4.8.17", isValid: true, path: ["GoodCACert", "UserNoticeQualifierTest17EE"], policies: [1]),
        Case(number: "4.8.18", isValid: true, path: ["PoliciesP12CACert", "UserNoticeQualifierTest18EE"], acceptable: [1], policies: [1]),
        Case(number: "4.8.18", isValid: true, path: ["PoliciesP12CACert", "UserNoticeQualifierTest18EE"], acceptable: [2], policies: [2]),
        Case(number: "4.8.19", isValid: true, path: ["UserNoticeQualifierTest19EE"], policies: [1]),
        Case(number: "4.8.20", isValid: true, path: ["GoodCACert", "CPSPointerQualifierTest20EE"], acceptable: [1], requiresExplicitPolicy: true, policies: [1]),
        Case(
            number: "4.9.1",
            isValid: true,
            path: [
                "requireExplicitPolicy10CACert", "requireExplicitPolicy10subCACert", "requireExplicitPolicy10subsubCACert", "requireExplicitPolicy10subsubsubCACert",
                "ValidrequireExplicitPolicyTest1EE",
            ],
            policies: []
        ),
        Case(
            number: "4.9.2",
            isValid: true,
            path: [
                "requireExplicitPolicy5CACert", "requireExplicitPolicy5subCACert", "requireExplicitPolicy5subsubCACert", "requireExplicitPolicy5subsubsubCACert", "ValidrequireExplicitPolicyTest2EE",
            ],
            policies: []
        ),
        Case(
            number: "4.9.3",
            isValid: false,
            path: [
                "requireExplicitPolicy4CACert", "requireExplicitPolicy4subCACert", "requireExplicitPolicy4subsubCACert", "requireExplicitPolicy4subsubsubCACert", "InvalidrequireExplicitPolicyTest3EE",
            ]
        ),
        Case(
            number: "4.9.4",
            isValid: true,
            path: [
                "requireExplicitPolicy0CACert", "requireExplicitPolicy0subCACert", "requireExplicitPolicy0subsubCACert", "requireExplicitPolicy0subsubsubCACert", "ValidrequireExplicitPolicyTest4EE",
            ],
            policies: [1]
        ),
        Case(
            number: "4.9.5",
            isValid: false,
            path: [
                "requireExplicitPolicy7CACert", "requireExplicitPolicy7subCARE2Cert", "requireExplicitPolicy7subsubCARE2RE4Cert", "requireExplicitPolicy7subsubsubCARE2RE4Cert",
                "InvalidrequireExplicitPolicyTest5EE",
            ]
        ),
        Case(number: "4.9.6", isValid: true, path: ["requireExplicitPolicy2CACert", "requireExplicitPolicy2SelfIssuedCACert", "ValidSelfIssuedrequireExplicitPolicyTest6EE"], policies: []),
        Case(
            number: "4.9.7",
            isValid: false,
            path: ["requireExplicitPolicy2CACert", "requireExplicitPolicy2SelfIssuedCACert", "requireExplicitPolicy2subCACert", "InvalidSelfIssuedrequireExplicitPolicyTest7EE"]
        ),
        Case(
            number: "4.9.8",
            isValid: false,
            path: [
                "requireExplicitPolicy2CACert", "requireExplicitPolicy2SelfIssuedCACert", "requireExplicitPolicy2subCACert", "requireExplicitPolicy2SelfIssuedsubCACert",
                "InvalidSelfIssuedrequireExplicitPolicyTest8EE",
            ]
        ),
        Case(number: "4.10.1.1", isValid: true, path: ["Mapping1to2CACert", "ValidPolicyMappingTest1EE"], acceptable: [1], policies: [1]),
        Case(number: "4.10.1.2", isValid: false, path: ["Mapping1to2CACert", "ValidPolicyMappingTest1EE"], acceptable: [2]),
        Case(number: "4.10.1.3", isValid: false, path: ["Mapping1to2CACert", "ValidPolicyMappingTest1EE"], inhibitsPolicyMapping: true),
        Case(number: "4.10.2", isValid: false, path: ["Mapping1to2CACert", "InvalidPolicyMappingTest2EE"]),
        Case(number: "4.10.2", isValid: false, path: ["Mapping1to2CACert", "InvalidPolicyMappingTest2EE"], inhibitsPolicyMapping: true),
        Case(number: "4.10.3", isValid: false, path: ["P12Mapping1to3CACert", "P12Mapping1to3subCACert", "P12Mapping1to3subsubCACert", "ValidPolicyMappingTest3EE"], acceptable: [1]),
        Case(number: "4.10.3", isValid: true, path: ["P12Mapping1to3CACert", "P12Mapping1to3subCACert", "P12Mapping1to3subsubCACert", "ValidPolicyMappingTest3EE"], acceptable: [2], policies: [2]),
        Case(number: "4.10.4", isValid: false, path: ["P12Mapping1to3CACert", "P12Mapping1to3subCACert", "P12Mapping1to3subsubCACert", "InvalidPolicyMappingTest4EE"]),
        Case(number: "4.10.5", isValid: true, path: ["P1Mapping1to234CACert", "P1Mapping1to234subCACert", "ValidPolicyMappingTest5EE"], acceptable: [1], policies: [1]),
        Case(number: "4.10.5", isValid: false, path: ["P1Mapping1to234CACert", "P1Mapping1to234subCACert", "ValidPolicyMappingTest5EE"], acceptable: [6]),
        Case(number: "4.10.6", isValid: true, path: ["P1Mapping1to234CACert", "P1Mapping1to234subCACert", "ValidPolicyMappingTest6EE"], acceptable: [1], policies: [1]),
        Case(number: "4.10.6", isValid: false, path: ["P1Mapping1to234CACert", "P1Mapping1to234subCACert", "ValidPolicyMappingTest6EE"], acceptable: [6]),
        Case(number: "4.10.7", isValid: false, path: ["MappingFromanyPolicyCACert", "InvalidMappingFromanyPolicyTest7EE"]),
        Case(number: "4.10.8", isValid: false, path: ["MappingToanyPolicyCACert", "InvalidMappingToanyPolicyTest8EE"]),
        Case(number: "4.10.9", isValid: true, path: ["PanyPolicyMapping1to2CACert", "ValidPolicyMappingTest9EE"], policies: [1]),
        Case(number: "4.10.10", isValid: false, path: ["GoodCACert", "GoodsubCAPanyPolicyMapping1to2CACert", "InvalidPolicyMappingTest10EE"]),
        Case(number: "4.10.11", isValid: true, path: ["GoodCACert", "GoodsubCAPanyPolicyMapping1to2CACert", "ValidPolicyMappingTest11EE"], policies: [1]),
        Case(number: "4.10.12", isValid: true, path: ["P12Mapping1to3CACert", "ValidPolicyMappingTest12EE"], acceptable: [1], policies: [1]),
        Case(number: "4.10.12", isValid: true, path: ["P12Mapping1to3CACert", "ValidPolicyMappingTest12EE"], acceptable: [2], policies: [2]),
        Case(number: "4.10.13", isValid: true, path: ["P1anyPolicyMapping1to2CACert", "ValidPolicyMappingTest13EE"], policies: [1]),
        Case(number: "4.10.13", isValid: true, path: ["P1anyPolicyMapping1to2CACert", "ValidPolicyMappingTest13EE"], acceptable: [1, 2], policies: [1]),
        Case(number: "4.10.13", isValid: false, path: ["P1anyPolicyMapping1to2CACert", "ValidPolicyMappingTest13EE"], acceptable: [2]),
        Case(number: "4.10.14", isValid: true, path: ["P1anyPolicyMapping1to2CACert", "ValidPolicyMappingTest14EE"], policies: [1]),
        Case(number: "4.11.1", isValid: false, path: ["inhibitPolicyMapping0CACert", "inhibitPolicyMapping0subCACert", "InvalidinhibitPolicyMappingTest1EE"]),
        Case(number: "4.11.2", isValid: true, path: ["inhibitPolicyMapping1P12CACert", "inhibitPolicyMapping1P12subCACert", "ValidinhibitPolicyMappingTest2EE"], policies: [1]),
        Case(
            number: "4.11.3",
            isValid: false,
            path: ["inhibitPolicyMapping1P12CACert", "inhibitPolicyMapping1P12subCACert", "inhibitPolicyMapping1P12subsubCACert", "InvalidinhibitPolicyMappingTest3EE"]
        ),
        Case(
            number: "4.11.4",
            isValid: true,
            path: ["inhibitPolicyMapping1P12CACert", "inhibitPolicyMapping1P12subCACert", "inhibitPolicyMapping1P12subsubCACert", "ValidinhibitPolicyMappingTest4EE"],
            policies: [2]
        ),
        Case(
            number: "4.11.5",
            isValid: false,
            path: ["inhibitPolicyMapping5CACert", "inhibitPolicyMapping5subCACert", "inhibitPolicyMapping5subsubCACert", "inhibitPolicyMapping5subsubsubCACert", "InvalidinhibitPolicyMappingTest5EE"]
        ),
        Case(
            number: "4.11.6",
            isValid: false,
            path: ["inhibitPolicyMapping1P12CACert", "inhibitPolicyMapping1P12subCAIPM5Cert", "inhibitPolicyMapping1P12subsubCAIPM5Cert", "InvalidinhibitPolicyMappingTest6EE"]
        ),
        Case(
            number: "4.11.7",
            isValid: true,
            path: ["inhibitPolicyMapping1P1CACert", "inhibitPolicyMapping1P1SelfIssuedCACert", "inhibitPolicyMapping1P1subCACert", "ValidSelfIssuedinhibitPolicyMappingTest7EE"],
            policies: [1]
        ),
        Case(
            number: "4.11.8",
            isValid: false,
            path: [
                "inhibitPolicyMapping1P1CACert", "inhibitPolicyMapping1P1SelfIssuedCACert", "inhibitPolicyMapping1P1subCACert", "inhibitPolicyMapping1P1subsubCACert",
                "InvalidSelfIssuedinhibitPolicyMappingTest8EE",
            ]
        ),
        Case(
            number: "4.11.9",
            isValid: false,
            path: [
                "inhibitPolicyMapping1P1CACert", "inhibitPolicyMapping1P1SelfIssuedCACert", "inhibitPolicyMapping1P1subCACert", "inhibitPolicyMapping1P1subsubCACert",
                "InvalidSelfIssuedinhibitPolicyMappingTest9EE",
            ]
        ),
        Case(
            number: "4.11.10",
            isValid: false,
            path: [
                "inhibitPolicyMapping1P1CACert", "inhibitPolicyMapping1P1SelfIssuedCACert", "inhibitPolicyMapping1P1subCACert", "inhibitPolicyMapping1P1SelfIssuedsubCACert",
                "InvalidSelfIssuedinhibitPolicyMappingTest10EE",
            ]
        ),
        Case(
            number: "4.11.11",
            isValid: false,
            path: [
                "inhibitPolicyMapping1P1CACert", "inhibitPolicyMapping1P1SelfIssuedCACert", "inhibitPolicyMapping1P1subCACert", "inhibitPolicyMapping1P1SelfIssuedsubCACert",
                "InvalidSelfIssuedinhibitPolicyMappingTest11EE",
            ]
        ),
        Case(number: "4.12.1", isValid: false, path: ["inhibitAnyPolicy0CACert", "InvalidinhibitAnyPolicyTest1EE"]),
        Case(number: "4.12.2", isValid: true, path: ["inhibitAnyPolicy0CACert", "ValidinhibitAnyPolicyTest2EE"], policies: [1]),
        Case(number: "4.12.3", isValid: true, path: ["inhibitAnyPolicy1CACert", "inhibitAnyPolicy1subCA1Cert", "inhibitAnyPolicyTest3EE"], policies: [1]),
        Case(number: "4.12.3", isValid: false, path: ["inhibitAnyPolicy1CACert", "inhibitAnyPolicy1subCA1Cert", "inhibitAnyPolicyTest3EE"], inhibitsAnyPolicy: true),
        Case(number: "4.12.4", isValid: false, path: ["inhibitAnyPolicy1CACert", "inhibitAnyPolicy1subCA1Cert", "InvalidinhibitAnyPolicyTest4EE"]),
        Case(number: "4.12.5", isValid: false, path: ["inhibitAnyPolicy5CACert", "inhibitAnyPolicy5subCACert", "inhibitAnyPolicy5subsubCACert", "InvalidinhibitAnyPolicyTest5EE"]),
        Case(number: "4.12.6", isValid: false, path: ["inhibitAnyPolicy1CACert", "inhibitAnyPolicy1subCAIAP5Cert", "InvalidinhibitAnyPolicyTest6EE"]),
        Case(
            number: "4.12.7",
            isValid: true,
            path: ["inhibitAnyPolicy1CACert", "inhibitAnyPolicy1SelfIssuedCACert", "inhibitAnyPolicy1subCA2Cert", "ValidSelfIssuedinhibitAnyPolicyTest7EE"],
            policies: [1]
        ),
        Case(
            number: "4.12.8",
            isValid: false,
            path: ["inhibitAnyPolicy1CACert", "inhibitAnyPolicy1SelfIssuedCACert", "inhibitAnyPolicy1subCA2Cert", "inhibitAnyPolicy1subsubCA2Cert", "InvalidSelfIssuedinhibitAnyPolicyTest8EE"]
        ),
        Case(
            number: "4.12.9",
            isValid: true,
            path: ["inhibitAnyPolicy1CACert", "inhibitAnyPolicy1SelfIssuedCACert", "inhibitAnyPolicy1subCA2Cert", "inhibitAnyPolicy1SelfIssuedsubCA2Cert", "ValidSelfIssuedinhibitAnyPolicyTest9EE"],
            policies: [1]
        ),
        Case(number: "4.12.10", isValid: false, path: ["inhibitAnyPolicy1CACert", "inhibitAnyPolicy1SelfIssuedCACert", "inhibitAnyPolicy1subCA2Cert", "InvalidSelfIssuedinhibitAnyPolicyTest10EE"]),
    ]

    static let certificates: [String: String] = [
        "ValidCertificatePathTest1EE": """
        3082037930820261a003020102020101300d06092a864886f70d01010b05003040310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313110300e06035504031307476f6f64204341301e170d3130303130313038333030305a170d33303132\
        33313038333030305a3053310b3009060355040613025553311f301d060355040a131654657374204365727469666963617465732032303131312330\
        210603550403131a56616c696420454520436572746966696361746520546573743130820122300d06092a864886f70d01010105000382010f003082\
        010a0282010100d9dc77181010186041fbe778100ff8847770ef2d6e553b11a699523f6df4bda197fa361e6e444211c853fe75869b5e371288a27dd9\
        7108d4493571ce46cf5bd0598e651feb423dca0edc4c90d85469cf5e38b22060dd83512edfdbd55b38915a2dcf9a33b46f9690e576146243698410cf\
        5441f935ea9ed45a979d5e1059bde0e4c35989d7def279b0876b02c059a12a0082156f6b1111005334743df4e1cc5662a2e465e823b1831d585308b2\
        332d96bee57d339e105a277353dd5d98e24b115358918fea7211ecbb94f20d0f50adf216b51a002431e515bd170690aa24b1acdd0c521ef08b6aabb8\
        f7eddf63b4ce9468bf5e96d04496f1f8f47a3a0a7915530203010001a36b3069301f0603551d23041830168014580184241bbc2b52944a3da5107214\
        51f5af3ac9301d0603551d0e04160414a83c099d67f6d847baa2d0fc18725688406d9595300e0603551d0f0101ff0404030204f030170603551d2004\
        10300e300c060a60864801650302013001300d06092a864886f70d01010b050003820101001e5ad90faf62a5b952bcbcec0c61881301aa0a0f0d47a3\
        9ea9b2171bf8a3d92cd28d38be3bb2cfd43188cfce69f48ec7b9700551c00687c695b4f66afa319e2dc417b3ede57a1961186e8cd1e40eda9b6d6c8d\
        0690ee2cd17958d884cd9b41d318e2fe91c65f002714657b12fa2fbda8bf348e2dcf174c585b300f2e69664526262198d3f390ae29875a4ec6bde828\
        7e0fa094e6ff5cb55c4fdd8a61590e05d2ffc569c0d3894ad1c2e5c8f4c808c3fd2a234f84005c2c442d838ac23d22c73c60f28a78e31b4665da998f\
        f863c1d47aa070a67aa7109b9dac7fbe14f044238758ac1015e8f3a0bf1e25cb36ab02695aaeffc06eb0439e089e193ca7306e8dc2
        """,
        "NoPoliciesCACert": """
        3082036a30820252a003020102020122300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3047310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131311730150603550403130e4e6f20506f6c696369657320434130820122300d06092a864886f70d01010105000382010f003082010a0282010100\
        d6b19146d92501d40164020809cf2307cf3d522b8f86ecf8daa9118485ecbbba4b06fa0ae8225170a0ce0c19319a851caa49b27f6fba5883caef4ea0\
        67a2022e569926d53d5d31b8f957557b5840d3d8e32a6610e7f454a05b68d909ff8dfaad8c09c4828889b93a466e130d708aa6501f1ef54eb11749fc\
        c0a46ea0edf9d993662a4b2540c83d2034c3d824de83c5014391489535fee9e3d42a0c38f7fffbaba85db0e3acba7d7dfc773bcc67e323e9eda85a47\
        5c42f9d2c724cca54c3b4e45f6ac15839fb86b76cbd7740714351fef54aa21a5f28774b6524bd2a6111bc95cff5d4e6817998c9e8656b179fe41b474\
        80da909471a8a80eeae6cefc5aa5030f0203010001a3633061301f0603551d23041830168014e47d5fd15c9586082c05aebe75b665a7d95da866301d\
        0603551d0e04160414422403eda54b769c97985c74ea053a1bfc35e49c300e0603551d0f0101ff040403020106300f0603551d130101ff0405300301\
        01ff300d06092a864886f70d01010b050003820101001e5480857efb9cdaa94f130bd95222ae2e4d3a3ee90f350c10fb15aecf5a114ba85f5c2a867e\
        5450e720f415561cf895a6abf46b62cf7231f2fa863fa80fa39a7ec29b29275dd5176610a9eeb566c3a0d0c875e45113a848ef97a5997958dd22f7d1\
        a7ac6c0fe8774fef809b579835a03089e059562f0e19124668c492e10d91357b34bf34f92384673dc630ccb42c1358d3ef190092834c1cf69230f022\
        42d7d81d7d93a8c9f8d81a76085b882220e865e2a7b4bba8fefa8a7b6f145bf77fba8525d7013adf9c02f6785df98cef6ceeaf5558d3efbb33d07eca\
        59b300f249f79f1e0734d855182e4202daad64aa50ef531432722065e2ac182df8f2154aa512
        """,
        "AllCertificatesNoPoliciesTest2EE": """
        3082037e30820266a003020102020101300d06092a864886f70d01010b05003047310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311730150603550403130e4e6f20506f6c6963696573204341301e170d313030313031303833303030\
        5a170d3330313233313038333030305a306a310b3009060355040613025553311f301d060355040a1316546573742043657274696669636174657320\
        32303131313a303806035504031331416c6c20436572746966696361746573204e6f20506f6c69636965732045452043657274696669636174652054\
        6573743230820122300d06092a864886f70d01010105000382010f003082010a0282010100be960f21f184b66903881e2f153c05b788391d370a4517\
        aff56f9e5d57fe7713d60bc10419d0ecfa3ba3dd3e806a46cc13cc8e27f880c4a4509f2a43e4744935394881c104f9779b110a53a86dbd15f8ee1d21\
        bd4cd158a9cdda5bd0cb30f81a4c108490bb4efd930cb0abb559b9137db8c4f50098160b9db20b278c908cb5d621afaeb05d2bd6b9b42fbedc8e4573\
        ec7429f614ff540384a1ff2efd35ae1d3afa0a83c42502ecc9b4bafed3fd59bc83dda3d2d05fd7fff4063368f06d555cc2592ea1dc4aac5cf90da31b\
        0f811a1b972be4d743ca36e777bd4e5171ba8ff2ee418b916f67e65e8dd8404dca2bafe24ad6ea12e75252a99aec3743ecf848dcc70203010001a352\
        3050301f0603551d23041830168014422403eda54b769c97985c74ea053a1bfc35e49c301d0603551d0e04160414da4daff4be645954b1801e588724\
        1e58eac59a7e300e0603551d0f0101ff0404030204f0300d06092a864886f70d01010b05000382010100d31a853a4782b7196cbc2c014c1e297d934d\
        eaaa684672458d80fbbe6694e9725000ed8451409579f2bc798a313d8c206e0dae4d89381ed4d317871bbecaf4e21363874ac19bb1745fb065caf705\
        4cb056ec5124e5a00a8ed34671af64270eda3e8ff9bda0e43e39ebc13c24501cc47d1bde5c913c26a4bb2882ffd3e492402361a9ffc59fd28ea5cc21\
        4112995cb70b96f546b40aa47b134cf19356b922e276dd407a286e75fd21fdd0bb83f7f135319f8414afa0a572192dc075a750beff427b7976218dcf\
        d4d01ccdd698fd163e804d9c7261224527372171138945e3832cec5172b5dbd5c463d7ce43cf27b3b44b89f877241a7836122f0b1d280d671ecd
        """,
        "PoliciesP2subCACert": """
        3082038130820269a003020102020110300d06092a864886f70d01010b05003040310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313110300e06035504031307476f6f64204341301e170d3130303130313038333030305a170d33303132\
        33313038333030305a304a310b3009060355040613025553311f301d060355040a131654657374204365727469666963617465732032303131311a30\
        1806035504031311506f6c696369657320503220737562434130820122300d06092a864886f70d01010105000382010f003082010a0282010100e358\
        a5d1e77e491b28bda179096c3c36932b718ff14a716c8601d57aad50690a96ebb07186ee93920ff04a5dabf3e3c42cea8d2fb7b53cce16934a464d7b\
        db670bf5fb3320456ea46d05ebd3af6772cb8b3ed4c6fb5341c3c761d06b3a6b891abfe347d4227beec5f6d79770a09d213a3ee59c7ae6aadc476196\
        a06d24aa8adb80483972415e2a87be1a7309791fc7cb38572d0862e819c91308c50a685c4cd91dc5488810e80da95e40e66c58abc438f1b4da413064\
        53ed546a752b88b774a9ca8ddee4fe665bc5536f461d9e74df1355d18322b1b97854446804f66025be67219a0fc9e8cc9298953133188888c2a73c1e\
        e0144510924d23ee4d854ad178390203010001a37c307a301f0603551d23041830168014580184241bbc2b52944a3da510721451f5af3ac9301d0603\
        551d0e041604145e3c84739e3070727198ae813619db220e7caf03300e0603551d0f0101ff040403020106300f0603551d130101ff040530030101ff\
        30170603551d200410300e300c060a60864801650302013002300d06092a864886f70d01010b05000382010100746b4d050db1e50d9db20dc2bd7c4b\
        8cc3b9223ee459327ffc163dd90b99ff366b56561d0a7e33aae5d7746a3de9f4aa272e2f2be111402564f6e1cdb378d34a8411374bd81a72a82adf39\
        ac478c0ef99a84ee3831068e6651b5dcfc2595e572e7df02bbb6258acd669eae6cde80e8ccc6aee906592258ddb7a54439eae7ac71dcaf8126126c35\
        1ee0886597fcc5c6a2e21a9cad7c391893c6af7e2e53a7de76f99a2a9d7fd565873e81243b908088c9a8f2dff279858bd47995930bc4c0727bf485d9\
        162f2c2323bff070ae7d2e830f516d8459507c1b981dd8e87d17970b948c3c8c5ba475cc0143c9813c26e87a0ef7f5d6d16ccbc425efbbda4c0c30f5\
        20
        """,
        "DifferentPoliciesTest3EE": """
        3082039030820278a003020102020101300d06092a864886f70d01010b0500304a310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311a301806035504031311506f6c6963696573205032207375624341301e170d313030313031303833\
        3030305a170d3330313233313038333030305a3060310b3009060355040613025553311f301d060355040a1316546573742043657274696669636174\
        657320323031313130302e06035504031327446966666572656e7420506f6c6963696573204545204365727469666963617465205465737433308201\
        22300d06092a864886f70d01010105000382010f003082010a0282010100d8bdf6413d20d3517af0b623a1c817a9d4134f7765071bc00943ecae9dbe\
        34a7b07aea122b6c8f2afb3f40de027b8a31e35400372d0aade74cfa4a2d5c4977f1e0c23d3752b9ebb80226fc5f05ea34de3b1f48d76f719779b0f3\
        75274945bae42ef57884d61a7ff3d55b1b4a74bfd6e11ed8cd60a2b315e8c383085c57064b6f5919cc78c9178cc706755026e4d1583b95fc4822c334\
        009ee608a5d62a9180631ae59c03a32357ef743fcd7449dc69da1e04bfcdbf4c1af4c03593e12e992a0f82049264499024809938931e122235d8baaf\
        a0e81b3da0a40c89699d1ce4d3a87c0f6242d4bc48c685f9ea54a4cd028b041b52d17e18d0b34eaa31d4af4299630203010001a36b3069301f060355\
        1d230418301680145e3c84739e3070727198ae813619db220e7caf03301d0603551d0e041604145820f69f300e66043da7c7d168eca0af0a54eef630\
        0e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013002300d06092a864886f70d01010b05000382010100\
        64a9211ab95e88990dc1baf9fec35a3c7714f04be672c532cb11c85284265ce7150c0162531b344d54c3a28a5e4cc0fa330fc7d875d7d443b3e35748\
        3221d15806462a5f6fd58d2debb0f968da19972f506719bb86467b3bd49d0b6a5d137cbdc7240ae1c4c869f11e74b2e1dbea8e205841f0666553e76b\
        b5d095f5254afb5476bdcbab5644c761e39e2bb0a58ac7e8e2f11d86a14d9f12ad9c8beef8b5eeaf1050be8975e0db8ba0e4cfbf2b2e47e2bda0da20\
        a0051931ba72efa7e40cee2eb1192b137f9c25bde4c7fa5d5b506527de7e75a55adf41d55eafa30f5570172a17f70a278a391f8e09a4fe7581c6381e\
        57193fc7001dbc5d2a23c0871a0aa7e6
        """,
        "GoodsubCACert": """
        3082038a30820272a003020102020111300d06092a864886f70d01010b05003040310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313110300e06035504031307476f6f64204341301e170d3130303130313038333030305a170d33303132\
        33313038333030305a3043310b3009060355040613025553311f301d060355040a131654657374204365727469666963617465732032303131311330\
        110603550403130a476f6f6420737562434130820122300d06092a864886f70d01010105000382010f003082010a0282010100b20e9896c81423e271\
        7942d0f9e201fb9ef1fdddfdaf3e7395ca9f8f3c64f79fa297e042d68dd5bb0b4823160c48d9a2ff91af06e18bb63034fd72c2bccf469ce373661981\
        50653abe8a2603b5bf585640aa2edc0cd104cd3f44ee8240a224013573d79e09895fc38b1bdc8b30e4e894594ba14be60280c6af2967e368187185dd\
        24ca160aaf899006b1b38b550a5f8e9007cb44cef287f219ae18df790a4c732d357be3a4bb602a7494d04838c306bbc8db5fab0772e78c9bd66e99bb\
        35b24bdf92e639cfe477660fc85c38bc9d2e15d9fde65284b8ce8763f3ed90936bdfafeac09d22c67b573c2c982f20d216a6926bef4b19b709ae9eb2\
        468083e217193b0203010001a3818b308188301f0603551d23041830168014580184241bbc2b52944a3da510721451f5af3ac9301d0603551d0e0416\
        041432072c9e745d2d5d29bbb17a8d3b1552b47d4278300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302\
        013001300f0603551d130101ff040530030101ff300c0603551d2404053003800100300d06092a864886f70d01010b05000382010100717daf46c1f5\
        3b51d0b01ffb2657fea2fe297c8c1f4f93c0beffa9e1ba3ec1672e98f202d438d493cc67390533dd1921432a936c4fb5386b80d5f8ced15259ed87af\
        2a53ba30790c613e0de6681ed99bb1316fb7e68859db70c71071a4d7be1063a57c9782026aedacd7f4916a316a7d1998decf20645a345015f4288726\
        5d2bb46077da1d65e7abb6ecf2408e0d6d2a3109e5a6c52d6f07653e7e63b7591b327464acace3aee7a15c69bb8170b64251e01ff31f260a5ac277bf\
        9f40f03c154cb3f295b91fc745a76e9d2b867f9572feb9ba919f0b9eef3eb24de97d65ddc042b6b5602b71552fdf087a8d138e6ac1100b5021dc7d22\
        5effc44c2bf706704715
        """,
        "DifferentPoliciesTest4EE": """
        3082038930820271a003020102020101300d06092a864886f70d01010b05003043310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311330110603550403130a476f6f64207375624341301e170d3130303130313038333030305a170d33\
        30313233313038333030305a3060310b3009060355040613025553311f301d060355040a131654657374204365727469666963617465732032303131\
        3130302e06035504031327446966666572656e7420506f6c696369657320454520436572746966696361746520546573743430820122300d06092a86\
        4886f70d01010105000382010f003082010a0282010100b1b72f358fdcdf6dc97e62d35e46b365a4244708ed6d27b319d048c4bbc8fae1691bbebcdc\
        3dfc47798032cf076e5cb38e46edc525aaf5c09f994c9e1acb838daaf4e23a79f0fed2f12852376904aee1258397f175e9b2fa71f7a563e07eb5cd89\
        ed0a0c30d40bbcd19286769e7deaad4b6c4d41e081f198e4aae63d96c42599a7d57ce3f12ad240f448e7a24394f7e99f9e187f9e06ebdb834a913d6e\
        b914344e0eac5a86bb401d154be80657a08d18407ba49a39f1c0843aeed3b318dddeae1b85acc25dfe01402b6c17f32d9321577dd90bd83f96cd8cee\
        5e813240bfe8ff648ce12535dcf7e1b6b1744ad12745bbe5345e4779fc6177c48b3c54637fdb970203010001a36b3069301f0603551d230418301680\
        1432072c9e745d2d5d29bbb17a8d3b1552b47d4278301d0603551d0e04160414b13e89e838c913038dff021bf89f5b30dddccb76300e0603551d0f01\
        01ff0404030204f030170603551d200410300e300c060a60864801650302013002300d06092a864886f70d01010b05000382010100624e50ccac5070\
        bb472952e7c97805cf5ca750a211981420935b60c0fd3f8fb101e7bd19518b31e0b7d908248ebee25a8a00a9b0db8d2bd6bb1579cc0305dfd8fbe1cf\
        2c6a1f116be003ae838e748e238e42eee242d357eef5785ce102771468033479dcb2a14826cfc18a3a25f783e73d88d94dfeb1518cb8a4053f08c5ae\
        73eb28c77e13644f4a8d7810a7b25b8d81d1ac558d4f20e814140aaa879c84dded5861fe6c8471f4293c453ea6864528b91d8a3fe77cdb5db038413f\
        e9cb69142b25197c8cb7b8d98dcb9295800e7113505a190c86246808c92fa8ed721801ef5c2a3e9067877b97e5ab341d726b8492790398f671f1712c\
        7be5e3b51e6123b0f7
        """,
        "PoliciesP2subCA2Cert": """
        308203923082027aa003020102020112300d06092a864886f70d01010b05003040310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313110300e06035504031307476f6f64204341301e170d3130303130313038333030305a170d33303132\
        33313038333030305a304b310b3009060355040613025553311f301d060355040a131654657374204365727469666963617465732032303131311b30\
        1906035504031312506f6c69636965732050322073756243413230820122300d06092a864886f70d01010105000382010f003082010a0282010100c0\
        d57cf4615c08dd7cd139887c60c22505ac2fbfb036f93ff2dc0249e3ec87146b086163a733b2ed11f1117e478642548083d69df08147eefaf5651979\
        49d8142c17e61c0bc4cf6d2f76a15e3cbf00accd263ae654fe934d73b5be320315f52c4be5da7017ce3e74bbaa1d55ed9b81cd825e8ebf62b151c01a\
        73cf260b9747d9c69c18519281e09d4e59818a844d58235e2fda538e9275560a292c1e59cad952715e69f8d82286b9c29112996b1c0a5f6f76497c93\
        6ca2c2afa17a393cdb8f35fea8eb8550f7eb26330849194ad8ad686bb77a14df1b2349b373544a8b22d155cdbc212f10cd773234aa12ef0004f66050\
        f334e7dd87d013d9a5eec9cc6c7e4f0203010001a3818b308188301f0603551d23041830168014580184241bbc2b52944a3da510721451f5af3ac930\
        1d0603551d0e04160414172cea03b80777813d65a5bf331fcc7ad298fcbe300e0603551d0f0101ff040403020106300f0603551d130101ff04053003\
        0101ff30170603551d200410300e300c060a60864801650302013002300c0603551d2404053003800100300d06092a864886f70d01010b0500038201\
        0100428b9aa4baa673f95bbe529f5c14c34f887e3012c024c01b3fac372f0afd321e3a68a13373d516bdd538e028f9ea7e41633b88fd6ca41e6cb028\
        95cd15e0ee013f7dd4806fa3975cd965557ebd1b42f1cdec5c32f24170783a64750fd0c3a25f3381bf8d6d79f44873deddafaa9ad06e96d127ac3a88\
        74a97872064f2838a8884c81366391b20fea2376e69a04b85392c6f502351cc526944b1409c6fb52b32287af1e43b96f2135771519f8c7e27912ae79\
        fa092e5936b8ae06cfae3b80a13087bb3b75407faeea44e6174d05f9d1748ca5bdd173085eaf0fece714bd0c2e344449d0a9f53570a9c9184d3305b7\
        07358b4fa79126bafd9d4def3ebcfa3a0eb3
        """,
        "DifferentPoliciesTest5EE": """
        3082039130820279a003020102020101300d06092a864886f70d01010b0500304b310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311b301906035504031312506f6c696369657320503220737562434132301e170d3130303130313038\
        333030305a170d3330313233313038333030305a3060310b3009060355040613025553311f301d060355040a13165465737420436572746966696361\
        74657320323031313130302e06035504031327446966666572656e7420506f6c69636965732045452043657274696669636174652054657374353082\
        0122300d06092a864886f70d01010105000382010f003082010a0282010100d73b796eca0aaeca0251a3abd6aa56cd8c96c9d71fc0bc4aa3974687e9\
        27433f8f9dda7c313420b987e2182868e561c7245ca5599c0bfef6b153f88124e90077245c750b865bf1e44ded52bfa48ba8286ad33da8a4dba09ca6\
        c15fe19b1d7489d18c355593e9e8deb7d8e2fc9db74620be110f93c6322c005fdf59d07be07e330af3d79f1456cb50a2b727552f6e861fc3277a439c\
        a789e3983988c955ab03050581e4f0001df11f3ebfee203d0bd5bde714424ed1d750778c00811d10ba2e059a2d82c3fbdb94d7082fa99b5b54bdb662\
        6b43f62f147d41c320642b037ceeedecccb8f5f7a02cb699a49a9ded5ebe6ffd8994978870dac39a6acd8a8a5df5590203010001a36b3069301f0603\
        551d23041830168014172cea03b80777813d65a5bf331fcc7ad298fcbe301d0603551d0e041604149894cbb23a16adf146c45a8b322b31b52d520ef9\
        300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013001300d06092a864886f70d01010b050003820101\
        001fbc8cccf5ee9bfcdb0d3dea9261bb64765878cb304ff0cc9e5d441cdc1bcb678b07125caceb6af2e239524f1481ede0ad961872b90f4e84fbacb0\
        554e012eed65bcbf23b19c2c99d5e2b2176894636999911d387f17f6c88e52fb71980a5e567c2cc8a084b1ce356384ab8adcf6b220c2da736dbc6f8c\
        b551a2e2d6c606c003dbe08e1c55864aa8dce67046ed1053c492fd73626967e2e7f2e769edc70e7f14ab17f2e056474fc878fee82bceed1e7b5968dc\
        0484f651300297d111186c6100811ed13fe8761694fbd3fdfaa91be19c7260102e6ab53cfea446ce4da50278efd207e7bab0ab4428cbc21f37b85f5d\
        17f7a8f5217437dffa2756d338e641d049
        """,
        "PoliciesP1234CACert": """
        308203c0308202a8a003020102020123300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a304a310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131311a301806035504031311506f6c696369657320503132333420434130820122300d06092a864886f70d01010105000382010f003082010a0282\
        010100e59b3089f863d9d4fb594f36eb3f53e15656c9ce2c82d1291152ec57b01b30e3054768a777847f7d24f2af0edeb33a614df7afff97816bde49\
        74e56ac5f3c2e4cf82ae2d8d21912d4d2965d326f193fbb2d54278b35653c0223442a2709b98d1e099c5b282217da536c4fe7218e11b87f26928af0b\
        e03966d96e405ece010988aa75226ca03946fc0cbdc41ce874ffaef19bfe32535958c284c6a390c71c6f72c4ae571ce24e361982031c85a2d33a052e\
        6b63e27c558f9bb0d256cc2570e29bb5a22c77ac9af552e68aeb481a858478b39c8e988cf25931e259340c6c7c4834f30ec4f5c9fae3fee97beae8cf\
        2f07ff180047a0b8c2d06bfdc8b1b9ebdf55c50203010001a381b53081b2301f0603551d23041830168014e47d5fd15c9586082c05aebe75b665a7d9\
        5da866301d0603551d0e04160414f6fda98c262cb4cfd6d3ebd41ead926a1dbb2450300e0603551d0f0101ff040403020106300f0603551d130101ff\
        040530030101ff300c0603551d240405300380010030410603551d20043a3038300c060a60864801650302013001300c060a60864801650302013002\
        300c060a60864801650302013003300c060a60864801650302013004300d06092a864886f70d01010b050003820101003c2ce28da5bfe931bacd996c\
        49617644aaec4521bba8c5dad4aec458caa409f1f0ffd4067bbc42b658504470b8ba326ac301db94e671d6dff4ee32d2a4fd91ed58ce7d2a02111e9a\
        e1ed7294a3ec3f70abc718f1767819e9cec918dd7632a3b6d9ddfcc93b867e06128ac709c9d057ceaca02c608ef68701b1cbc0d65e3d683a3b9e46d2\
        b40734d74ff69c58afeb175ab01371bbe0cb4d1c879c352a0dac49d3ac2c896c51b3e2e94a8bf69b87183c21b7fe1cb92df403f5c44f3d4042486547\
        efbae4f74ecb069a7966700c351c7295d43dcf611b8c4e8a839646231d546e9bd4c37e98157eb2016523ef051c3d3d6602b66aec459907269559ad89\
        74dc063a
        """,
        "PoliciesP1234subCAP123Cert": """
        308203b030820298a003020102020101300d06092a864886f70d01010b0500304a310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311a301806035504031311506f6c6963696573205031323334204341301e170d313030313031303833\
        3030305a170d3330313233313038333030305a3051310b3009060355040613025553311f301d060355040a1316546573742043657274696669636174\
        657320323031313121301f06035504031318506f6c69636965732050313233342073756243415031323330820122300d06092a864886f70d01010105\
        000382010f003082010a0282010100c689d171ab5a5a6b100587bd56573f170f025ec68df830270755c11f66176323c80c07de6d14f1429db5abab33\
        d8b71ea469d2bdb9f3933b20d277c1f3823ebd6988eaadcbeb27515e346dca9a5ae6a8ec65fca49e8aff01d6e813291bbf1fdbe7310150173b3adda7\
        2076fff26c61c395a73bb115c6d8314e5c79944d1265d56db9cec6e9655eefff925ee56a62721992ae3ad187140371ada030b1da86140df6f7aca2b7\
        82338b2379cafc9b25ae678d03992e8cce7b4e5e49c005de9e2e175c20cb474698ca61a5689ab2793ff7fd2bdd76a109901cb22fdd8802fb1bba7d34\
        6e33e2639651070b0149dab0b5cf3036d3cfb28ba8fc70fd82c62e89e73f230203010001a38199308196301f0603551d23041830168014f6fda98c26\
        2cb4cfd6d3ebd41ead926a1dbb2450301d0603551d0e04160414b9aa5081a6346651689d42ee29886aec1cc87cf7300e0603551d0f0101ff04040302\
        0106300f0603551d130101ff040530030101ff30330603551d20042c302a300c060a60864801650302013001300c060a60864801650302013002300c\
        060a60864801650302013003300d06092a864886f70d01010b050003820101000f1f87eed98521ef6720af66c561246dcd27a8a2c9ed3cde7afdd712\
        18f465f125c00660aefec218159c9f4672b24d4c0a3ce6cf9b491ca2402712490c902778d27d26f638c8248692b92be2368703b3070e7687d0c787ca\
        ff0fff896f157af1a38e1ac36cd51ab6da6939671a1e438003e527c9c2c244f61998d728791df526043719b1500f703d194e53bd08d991151b880c9c\
        dc44cefeb0ae17ecea67a14ca013098098ff43aa6a5722001cb0a6c2af4c4cab8b0e14b2501f17ece05ddef1e2b8247ea291521af218b85a6cc80db4\
        31d9a78b47094aefb4f01819c46b03c90b50d789ecfbe902c3bc52251f831ef38a93c2e88cd1fa6a7f886c93395b3ebb
        """,
        "PoliciesP1234subsubCAP123P12Cert": """
        308203af30820297a003020102020101300d06092a864886f70d01010b05003051310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313121301f06035504031318506f6c696369657320503132333420737562434150313233301e170d3130\
        303130313038333030305a170d3330313233313038333030305a3057310b3009060355040613025553311f301d060355040a13165465737420436572\
        7469666963617465732032303131312730250603550403131e506f6c6963696573205031323334207375627375624341503132335031323082012230\
        0d06092a864886f70d01010105000382010f003082010a0282010100a2e8dd46b65efc6dbfc5997437699293c53cdfd4676bb44efd7c351c693dc983\
        236a4759e035707c982f8efbb8af2e2931b83b6463689615d2a16e1f574708f1555025428ba0fbec239b3a92015b91e25b291f1cae26a6f8dabc427d\
        b74ace3978c14ef9682294ff59a5fa27a41cf8cd08dc36630fc359cd3ced57ccc4d550c7c1c076e1601290010867bfa923ac91aef245fd127ec451b5\
        06df9799b4f837cb7c3e6f27a5d60484ea74b4794c070237d297b48c107ced402ecadc62adc4a4b6b48f565e8a59be3ace3e244f021acc14e5110bc5\
        c97366d1e0d6cea9c0090a3a9844d22c1f064807ed6832e628b9c3be4827df28f7971065ff04d0d7b43ccdd30203010001a3818b308188301f060355\
        1d23041830168014b9aa5081a6346651689d42ee29886aec1cc87cf7301d0603551d0e041604144ef45ea1f908307b65ac92c0110b2cd3b496071e30\
        0e0603551d0f0101ff040403020106300f0603551d130101ff040530030101ff30250603551d20041e301c300c060a60864801650302013001300c06\
        0a60864801650302013002300d06092a864886f70d01010b05000382010100bcbca8d6c70ee7f66a99df53aa74a51d8766d5b0bfd0a363c3659a1119\
        7b32ef801e7238326f8d890a360bd4e85f290932d30e1ce99dc899f79adb4a63ee4fa4a07153372c0e30361c1eb209c7ef44cc06fe40ae421a6284e0\
        8b324dba301c13fc912749f2a6095bd29ec5b1cba3e875128e438916db7d858e89867626b06966cbbff20782b7d2d7c27f0a94c7e369ac116887dee3\
        0afcc52d77c2d013d502d7e5d98ceff828d30042fc44af8fc2a6b88da40ab5aa2d2d24d1b5cf3e0e6e18e856271cb2d1b0f1dfeac38d88bd51667ef0\
        de6e2cae68dfd328c27e83cae96bb06c56e8a3082cd972575f8bed12fc2e304e3d2f07651a8f1fc5bc35cedf396d32
        """,
        "OverlappingPoliciesTest6EE": """
        308203b030820298a003020102020101300d06092a864886f70d01010b05003057310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312730250603550403131e506f6c696369657320503132333420737562737562434150313233503132\
        301e170d3130303130313038333030305a170d3330313233313038333030305a3062310b3009060355040613025553311f301d060355040a13165465\
        737420436572746966696361746573203230313131323030060355040313294f7665726c617070696e6720506f6c6963696573204545204365727469\
        66696361746520546573743630820122300d06092a864886f70d01010105000382010f003082010a0282010100c3d150b76686703bc8ed4e36402a8c\
        80e6e13a17499505894a023a129423d21100be13d42e94a90b7a6a8919c1ce62bce91ee3cc493d4f19c635816a0d2ef133a31d923fb4ace2a69f3548\
        c9c105adc40b1f18256068fc3f04a0b6f12afdf22e79b259284a12fe30abaf25469c4518e09594360e1ba8e1834854eed09063f6548a38e1f7821fa9\
        f6b260e47c1cf966e36f44b2f291911ae497b2e992ba01aa1caa314967c4aeb9d3411725b3b56a278cbc309c25c3df6adfe5dad1a54ec288b7a1c3cc\
        9a002bb43374ac76cfefee2d35c1ec22397fd965d4a241949f6ffd1925b980120e270dcd77a86fb4e4b69e519ffea50e28cf23ff08d62262c617c323\
        910203010001a37c307a301f0603551d230418301680144ef45ea1f908307b65ac92c0110b2cd3b496071e301d0603551d0e0416041492b833dc7505\
        4270cdeda327a0adf86ee7586d4130170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300e0603\
        551d0f0101ff0404030201f6300d06092a864886f70d01010b05000382010100629025da48e288612b31dd340f2a06e933440cbdb7f68a8b3d052370\
        b89bfc2c55f3f9bc45abeef1e46c93c4667728b801d21ca920bbba33a45f46902e1fa791249c2e5df5cceb0ff2daea82c2a3484793f0c96a2c063aad\
        04051965febf5555395dde819e967bde304dc7172027bf6cbdcc3ee8014f5e573280b8d8761ba02cf840ec13722a603d93146b9e9ea408b877748d6a\
        ed0a65e7962dcfa62ec820077b734c742d447ba736ed1c0919f0a30ca864081fcb4a7de36d4fb2ffd94e49a3114a400f2a7f9d929ef75292672735f9\
        eca25bfd713eaba478e26ea114d927213519c83e52f14b85d60f76f5c8c18fe6ee7a3c68dcfd63c47f516f5fbdfd1115
        """,
        "PoliciesP123CACert": """
        308203b130820299a003020102020124300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3049310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        31313119301706035504031310506f6c6963696573205031323320434130820122300d06092a864886f70d01010105000382010f003082010a028201\
        01009f7ce0c68a1a781f178f7b8f3eafb0ee68f4bf24d98b616635ff7f0570e26faddf29d6d6481298bf6e08ece897569f64f914f7c56d069188ce43\
        a3fdd51f9a16c50219b898b55b0935684369494671c978530c445d81688c3315a2ff8fa3217e316f63d7dfd6b0966800ae02690521c8dc7d2ea81613\
        386f7ecede115217796975e6aba6e8400f757ae692997686635f163f87a17f9e5c254ed1d77f0d81bb677b54131360d7d19d329417d2f9d5920e7136\
        d81329708d88de4144d765abd6adb2c80b5622c37d647fc338d2f59ea52fa91c3e6e88a5d442edafb412941165617ffe98fc270ce24bf247e344b963\
        455658cd56693d007191fd4fe6cfd558cb870203010001a381a73081a4301f0603551d23041830168014e47d5fd15c9586082c05aebe75b665a7d95d\
        a866301d0603551d0e041604148c280ada0d091462ee3d3d96b871931289eae863300e0603551d0f0101ff040403020106300f0603551d130101ff04\
        0530030101ff300c0603551d240405300380010030330603551d20042c302a300c060a60864801650302013001300c060a6086480165030201300230\
        0c060a60864801650302013003300d06092a864886f70d01010b050003820101002b45f5236e788b391645ad196b652bfd7633aef64ef8417a00408b\
        d445f55826951f159ac0e2206737c9a541c447b6f9da6f539fa893c118fe8c9e343b57e3a56efb4d7fa8a1eeb63a00eb9f19e2e9946af9aaba7a9930\
        7b662d75c21af9081bf0f18ac16fd6474b9c23a1671b7f1fb8a6b7605e9dcd05102a9b470962e8680768ec16f847c9ea750787157d571e9f0fab0e66\
        1810ae14022beb9804d1caa579f16ce1f4bb680212176adc3911d6f7fee4513dacb9bce69949aecdb8991e63bd713e28ce987b86b8d5363b4ded24eb\
        5343c11001cfc3c13beeeb112976f433fc6ef13e5b1e4568df8ec7188b23e62cadfc1e7ae12c29bfe049e59950c08b890c
        """,
        "PoliciesP123subCAP12Cert": """
        3082039f30820287a003020102020101300d06092a864886f70d01010b05003049310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313119301706035504031310506f6c69636965732050313233204341301e170d31303031303130383330\
        30305a170d3330313233313038333030305a304f310b3009060355040613025553311f301d060355040a131654657374204365727469666963617465\
        732032303131311f301d06035504031316506f6c6963696573205031323320737562434150313230820122300d06092a864886f70d01010105000382\
        010f003082010a0282010100ad44ada91e1bd21e3b0476c058f31c225a1891f6b8012798f5bab339e8f09e82566e3477f34cc604b1c1f41a4633ae7c\
        373af484527c9603c03a70287b70b31d29bb22792087e1b42df20589187c42925a8339830ebcfefa507ed225bd3709df6f1810cfa0659dd74058063c\
        65afa6bf1d72d3d2c4d6be6691f978f9c661ee90922de92f791dabc3d9e7f486e8be7120f479f67f4257e7cea73632ffdcdfd507de0e7277d945edc6\
        9f8507959071c1ae91a654acb83c1e3be83ca0f37d40df63db408fd74436d8962c66ebc73c4d378635b295b6f172aae95080ca3b27a1ca02352ba2b5\
        eebf425ae4ab4733dc41ee1c72ce9e7fed4f3795996e6f753405d63f0203010001a3818b308188301f0603551d230418301680148c280ada0d091462\
        ee3d3d96b871931289eae863301d0603551d0e04160414ce00dafdaa9340f8c0a079adc178ce1dd727f69e300e0603551d0f0101ff04040302010630\
        0f0603551d130101ff040530030101ff30250603551d20041e301c300c060a60864801650302013001300c060a60864801650302013002300d06092a\
        864886f70d01010b0500038201010057579daa9326a7625f1bbdcc39c3f0df37dfa1060649fdd495b25feab6e6b5c07088ace362f1f606abdd0f43f3\
        c31f8f87aad1bd3caea85e97900a1d318537e376674bb6fadb0b65c745e1a094c649e8a7c2c20542c56e29d4df7508126d20c6238407ad2ce3ca3785\
        764e2cc723fd90670a4aaab0c53189d975833d5db85969baa1e36404eb905745a6522805bce040a216825e113222126ba77bd84ff8662fd844d012e0\
        44efe681869942ad7818af04fcb7f34520397814020904dc8933c9dab3155cc57707bf47c1af5d06e5e97d508d7da7eab8d6bcef1fff88167c913444\
        6c151cea6450ce918d027384e7d38270fb7396b1211b09b001ed78377ac2c1
        """,
        "PoliciesP123subsubCAP12P1Cert": """
        3082039a30820282a003020102020101300d06092a864886f70d01010b0500304f310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311f301d06035504031316506f6c69636965732050313233207375624341503132301e170d31303031\
        30313038333030305a170d3330313233313038333030305a3054310b3009060355040613025553311f301d060355040a131654657374204365727469\
        666963617465732032303131312430220603550403131b506f6c69636965732050313233207375627375624341503132503130820122300d06092a86\
        4886f70d01010105000382010f003082010a0282010100d908e4383fa92665ddceca8767e980f45016efa2d1fd3931d7e731ca73579e91418c307dc2\
        450823d337bc83e378e1a1b74f781573b40d5e95a7cb020a43b91a0417585306c4daf617bf7bc33cad24911dc0d6be723c0c4eddf76b1928aeb67b67\
        e87dc7b467ac4957f04f3bd58a3c06dd14fa49fa335de2e939dd3e6abae79a1f502504b5c711020ae979e0ffcb84908996bcea038e1bd40a31e359cd\
        b502cdfb24a34315fbd568b6e5cc5f817eccf1927502642b41b306fa8503f173e2859dfbde16e74081c9a28fdebe01e9a17df5063d70830fc44554fa\
        760f465b009a57d34c2f40c518f985c2fa1174c42d8863be30bc39c91952aeca5d7be1cb6c06090203010001a37c307a301f0603551d230418301680\
        14ce00dafdaa9340f8c0a079adc178ce1dd727f69e301d0603551d0e04160414e41b3e46b7e6c8a9d8edd1337f05e1f15d1224c2300e0603551d0f01\
        01ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d06092a864886f70d\
        01010b0500038201010089727f8a0e5fd3c8ce969acc4fc5a7a3d14455e10906a24a93e8514fe77580622ca63eeaade509e4f535469e3b5440a5a1db\
        beb5746524a828ca060a11c0406e44c1da3bca92e792702acf1703548905fc3b52163b4ceb1ec3775aaa17eb2f474aa53e231cb7836d70e1eab412e0\
        9b13e5ea1a0dd39d1aa19a2f616c10fd906ddbc92179b29e8c07d3de5980716df75722b0b4df89eeba0634f0d77c98d248727c7980e4a095067a6161\
        0da0b477072a1355635bfd470badf64a9c761b7e3ba7dfde934558300cc6c53624da7b1af7368aacb6f9bb96bd9059fed2db8539d510928033a29b56\
        b8fd5896c58dbb2e08e05ddf3f5f8ee2a663fc285823000b2760
        """,
        "DifferentPoliciesTest7EE": """
        308203ab30820293a003020102020101300d06092a864886f70d01010b05003054310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312430220603550403131b506f6c696369657320503132332073756273756243415031325031301e17\
        0d3130303130313038333030305a170d3330313233313038333030305a3060310b3009060355040613025553311f301d060355040a13165465737420\
        43657274696669636174657320323031313130302e06035504031327446966666572656e7420506f6c69636965732045452043657274696669636174\
        6520546573743730820122300d06092a864886f70d01010105000382010f003082010a0282010100b5f9a8842a77f530ecc460da04231e84deef7e7f\
        3319736b6c991880a0248be3d95edab901c61974e0b05835ad668951724c186aa5db3d3bc596bb58baee21303ed64535059f3bcd8e1a89f146fd6be0\
        22d5c586d0c1f8e4f89121096623563a0f3df7a030ba1715eb0f29674726ee27606ff80c27a95b788e43374e287fda23c4a6eeaba2732ca2cbc4b426\
        85ad570b63ea4941ce1e24b7c9f5fd84494f9eb3912468e70d9d37a7f97c7886ff27cb3e2fda2ca2a437eb72a6f37edb771ba2a18bf8d83e181c72f2\
        9419bdbd3bb177b476df8a9320d27b8ce4a0e37ff40cf83480ef2031f675d8946fcbe0f23fe02c925ed10c632ec5346acfc9a83c6a55d53902030100\
        01a37c307a301f0603551d23041830168014e41b3e46b7e6c8a9d8edd1337f05e1f15d1224c2301d0603551d0e0416041499f87ac542c3c77304b807\
        ab64a9e25d35fe9f72300f0603551d130101ff040530030101ff30170603551d200410300e300c060a60864801650302013002300e0603551d0f0101\
        ff0404030201f6300d06092a864886f70d01010b050003820101007f36e5d4e72b0da0fb4867881f6de197e7e63d628a2616cfe9050cf4d4461d522b\
        15ac7175fbcbd5826b539638cdca8ad0eda961eb290df35124e1493150283b3c16ae18b87fd964648884694c88a695cf983a48d9441eaeefe6bceacc\
        beebddf7f15e2a2d8ab6acb1347089823dd9f697583d4bf7a5a77b71d2082d55778d16f360f4b85a0bb0421084130ddfb7d0fe0763d73123e1bc404d\
        7c0502d316a7eb23834755e38088a190bba241effcd01aa5779117d226ff48ef492bfef26dfb2c15c9b1ce36acfb481e6728368033f81f52753c1a19\
        2f0e925d32780cee8222e774121358de5650a5652537b097940262aa2438b4f0eda3d5d97102784b69c725
        """,
        "PoliciesP12CACert": """
        308203a23082028aa003020102020125300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3048310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131311830160603550403130f506f6c69636965732050313220434130820122300d06092a864886f70d01010105000382010f003082010a02820101\
        00d46dc84abeae5f8584ef8d1d524e24dd8e8830d6376768ef46d74606d244cfa1cadbd99a156d0b0743beb73aeb04a89eafbfe7232710cc36497ce9\
        b24e1b7997e5579216055a364c5f6376845aef714ccd57032108a04fa2595081890264dc5697d76c08465cba4677309857d1ab91d5a778e2e7d82d2f\
        b4a03da7204effad28d49e68dd33067c3efda94fd48599be529d23968b69b85a3fc22d5d2274f24d62cbc104ce2c797dd8608e37e8d0ee6c9eb630b2\
        e4e3d28bf61eb603b58af9851faa4f13b182953812f7028796c740283fcdbe12474572af50157f211a34c266126e93e60c809a204013de3afd1d5ef7\
        5cde0f90e908f1bc827f8b83e738c703750203010001a38199308196301f0603551d23041830168014e47d5fd15c9586082c05aebe75b665a7d95da8\
        66301d0603551d0e04160414d85f35e29ac1372a26ce83cc730e70152a3ae231300e0603551d0f0101ff040403020106300f0603551d130101ff0405\
        30030101ff300c0603551d240405300380010030250603551d20041e301c300c060a60864801650302013001300c060a60864801650302013002300d\
        06092a864886f70d01010b05000382010100926a58e86a73f2db577184d58d9271b47e47061659e0c4233d859bed8a33d4583ae0151eb8fba6f0a207\
        f8aa322456093e6438e86a29deeaa8b018f64b7919f739b339df0f2016220a7e62359e46ccd84abf2388096583e27cc798887430b8ce37d1f968e291\
        3d8a908f6476beacb3aabe7f60f3ec6c20088f7d5add7ac454def5d7ad5a3ce9fac1532497cfcd902fb1b4bceaa45c4d75195a01d99fede4f9311cba\
        278182fe57fe60aa7a45a3dc2d04e39734e3178001c436e3e7b1858929f9973cf6fde5af37d8b4120ebe2e109ae36c098f622f8abba1fa054ea917b8\
        78b8c8c9570ddc1c1cc050980651680274d58340a72de478b303232949875379fcea
        """,
        "PoliciesP12subCAP1Cert": """
        3082038c30820274a003020102020101300d06092a864886f70d01010b05003048310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311830160603550403130f506f6c696369657320503132204341301e170d3130303130313038333030\
        305a170d3330313233313038333030305a304d310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573\
        2032303131311d301b06035504031314506f6c696369657320503132207375624341503130820122300d06092a864886f70d01010105000382010f00\
        3082010a0282010100c38e367dd45383a26ff84942a05a8ab5e4bba1e8d9490da091dbf18dc08b1ecba3c99c5bd54a32bc09dacbdafac3aa8e4e0b09\
        e08d583b45d2449a3af52f388c5d98d7f33c09d612fdc0881552da07c74e173f9ce782cc81590d2501820c9258986596548becff210f5fcc08b62731\
        97a11506afd46211c7ab56ef7078bc37683fbb39f52c7598ad6da43e45cd6cf900d32511d3bfac378c8bfb1762e0ba7b216018a8582d5bd82c4038a0\
        a9e8804b7de04ecd278ec759ea898d689a6e2a2979cbb9a5f78ffc409e62278575305ca781aea1edf39b48cbd6f317be0906374cf7547b6ef3e097f5\
        3be9dd305c5682fdebb24ab99d3b17ee54ca8ca98638707c950203010001a37c307a301f0603551d23041830168014d85f35e29ac1372a26ce83cc73\
        0e70152a3ae231301d0603551d0e04160414229ed70eb848ce090e3a5dbed64d5823568dcbd6300e0603551d0f0101ff04040302010630170603551d\
        200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d06092a864886f70d01010b0500038201010050625ccb\
        da7a27473ef9c3d96780c3d1921fa0229afe32e39611a59561d62feb5127d8de07218c6e9b875733f9686c9943dcbb4d7c0c18e4c2d295dffbc69446\
        fca189e5510e8387f927c7270680520872897e6fae760d70633e27b08a6ca02a14b9e2cb9da22c24d488547fceadc1b1c1c59d29ac79b9dcd51a6eef\
        f8828cca7dfe4b5072dd550008663c5f21adcde401e1c47642b851868c72509fd6b617eb17952cb7575456d08d219f0124c11c493bc0b278f335b987\
        b9d8f4fc3880b97305e02deebd49dca19b05a0ac3e553de8141b0b5f54153f069e5d1bf3909bbbbc9c9905a5b1be6e62824a6a0a78b7e9463ea1aece\
        94accb9f2ec9346834649e5d
        """,
        "PoliciesP12subsubCAP1P2Cert": """
        308203963082027ea003020102020101300d06092a864886f70d01010b0500304d310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311d301b06035504031314506f6c6963696573205031322073756243415031301e170d313030313031\
        3038333030305a170d3330313233313038333030305a3052310b3009060355040613025553311f301d060355040a1316546573742043657274696669\
        636174657320323031313122302006035504031319506f6c6963696573205031322073756273756243415031503230820122300d06092a864886f70d\
        01010105000382010f003082010a0282010100b70ed3bddfbfc7392506dd7230f0c34a4d18ada0faeb0102f4d099c5a167726145dba9a1df206d8ac4\
        90c59e6ee6e6c33d2aa5d9cc4fd0cdf7c2af0719efcd3d6a52a006bf75dc5232c68359a901a4ef9264b11e600199aef840abfdbff0fc55fbc71b9933\
        254d073e59c9672f7255366ce69a9da4a744ffc4a49ad363d1f33de975caa66a6ba6e0b3961bee8e98bedd24126eb5c52b670581c5c7b11a7e721466\
        6f76cb860d96f9cc94f8597e61432bdb8a658de18665f3e44c49a35c1c46b02f21623c15580a7a3297f451abc0f5eb0a4c972c1479f7acc9db059bf1\
        be0995d58351068f82994987f1059c799dc0b61378dd25d43ec1439936b94e1017c2c90203010001a37c307a301f0603551d23041830168014229ed7\
        0eb848ce090e3a5dbed64d5823568dcbd6301d0603551d0e04160414c7a537a7d0fa24e57cdfdbf25d69dbeecaf699ee300e0603551d0f0101ff0404\
        03020106300f0603551d130101ff040530030101ff30170603551d200410300e300c060a60864801650302013002300d06092a864886f70d01010b05\
        0003820101004bbf4b9a0703b35a42a3444b9ed858e9d4e50866b5cf54d5384441b9fe55582e263ba51d319a756a121e823a1c0b9289cf2a4dc93ea4\
        20648fe8d78137dac3175b26631d4cdb899d574c73425106d65718e9f7ad22f682fd4f62f67008a91652b4d300e7d816e0b1f572d4a5448a04ac9151\
        fc3b0a9033b42ee9a7bc213bf6ab363e2917b8914f8ffb43f8a9d214d8599022f85092a65fb834817874cb45d0414ab3ab03ff5688ad199259f1978d\
        be74137de31a4bccf8fb66c833375037c03256d4a95ad9d9d395539a760109f163c79cf77f5b2b1ef1bce23cc079d68dd4aa6779b76cdf0bcb5b6b9d\
        f09ff7b7f9a52cd9a01d61438d76226dabf73fe43a0f
        """,
        "DifferentPoliciesTest8EE": """
        308203a930820291a003020102020101300d06092a864886f70d01010b05003052310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313122302006035504031319506f6c69636965732050313220737562737562434150315032301e170d31\
        30303130313038333030305a170d3330313233313038333030305a3060310b3009060355040613025553311f301d060355040a131654657374204365\
        7274696669636174657320323031313130302e06035504031327446966666572656e7420506f6c696369657320454520436572746966696361746520\
        546573743830820122300d06092a864886f70d01010105000382010f003082010a0282010100c199c00492580f615d6f2ce4b71cd9d6108538c62c4d\
        7c9a8803057c9ea5eb431edad1eca65de43b8a3c829063d3386f97e521e5ecc4f5118ba70127511db0206ae53c20c85c1b76bd196e9c3f5b93d38707\
        a52e5627d494ef53033d198b37d628af2a6064fdd9c6a226269e20d4a598ab0a9e809dbac2efbc2699851618fbf4c6064666ccf538acc603d93f4932\
        26ba18712add3493173976946e6b09a50c30bb3b839f836d1fe9d3a5a1f1eda6f604acaa2982b2c6414b9abf3861b0fd1ea6bdfdcccb2461744dffae\
        214c1e9e11f295bb164651e2ad103416a1da813225d4ef7ea6d36c61c406b58284e26a8cb51a2177718c80aa89c7b20aca31bdb925870203010001a3\
        7c307a301f0603551d23041830168014c7a537a7d0fa24e57cdfdbf25d69dbeecaf699ee301d0603551d0e0416041417a16faa176c53810d141d5daa\
        ec1f1ef496e7f4300f0603551d130101ff040530030101ff30170603551d200410300e300c060a60864801650302013002300e0603551d0f0101ff04\
        04030201f6300d06092a864886f70d01010b050003820101000480a4cc1f868922235e0e35682c0fc4347d508e319007a450441565ac23b14fb723d1\
        b0b5487691c2060d42aa55bc84cf4430e6bc20606537fadfb17fc46d616d393503e553571bb1c3f6a7dec5575d75fd3586ac8b296e8841465d886cbc\
        9633769ee2cde648ebbfa11a0186db72b7e092b4a207574d32f486d190997c02cd5c097ce67cb883597abafcc699bea4dcee85eacd4d38ca49b94a47\
        96067d1a077a3591bad6fa580d2307ce49df76ebf36c7872af9039edc78b3df26b0b37465cd84a86d22babadf37e4205082f0cca00167324973771ed\
        c5c1eeed04f3e0cdeb5480fab55520f8fa93fa8b5eb86afab6a789a59c0ce31664f5569b1da56be22d
        """,
        "PoliciesP123subsubCAP12P2Cert": """
        3082039a30820282a003020102020102300d06092a864886f70d01010b0500304f310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311f301d06035504031316506f6c69636965732050313233207375624341503132301e170d31303031\
        30313038333030305a170d3330313233313038333030305a3054310b3009060355040613025553311f301d060355040a131654657374204365727469\
        666963617465732032303131312430220603550403131b506f6c69636965732050313233207375627375624341503132503230820122300d06092a86\
        4886f70d01010105000382010f003082010a0282010100aed97234a7aff45fef2b4cff0532ba892a3142d9f0c91f37ab3185791c68c131b315252d7e\
        57e9a336b8de7db12b9c3e0e959e9d7be7247536413309fb61870dc345b66005fc8275d919164b12319baaf549157a47b23af035d7ed3f79383279a7\
        be078c2774f56e65058b04ad99ff4103fa96a66c5b968d500bbdc829245fbce42b2a6db1d6df678ae0620c506c106b866d6fa818cc95e9d060ac07c4\
        bf9af8448a9b7326ea056588d55d815453d1406a48c3d215a379ca63d254d1f3d1fa6de0075468ce91d5bee1c11320051bee902f3b6659572b3d7663\
        3c2d17faadc93211373b73760aa79ea81442cc909dda1b0df3aac9ced26327385988ce1a5c28450203010001a37c307a301f0603551d230418301680\
        14ce00dafdaa9340f8c0a079adc178ce1dd727f69e301d0603551d0e04160414e9fcb65e56144e061dd132fd88606b10f8051b69300e0603551d0f01\
        01ff040403020106300f0603551d130101ff040530030101ff30170603551d200410300e300c060a60864801650302013002300d06092a864886f70d\
        01010b050003820101004d9c8849d5a5ba162012d884063e2b332783b068d78dbe1d68954a09feee72c45d7383bfcd18d0e82f56997196288ed43fec\
        bc2047b856fce2d586e5a228d2d6708abedd1ac9a25f152f0c157248b6df7ed25958af8da5ca4189fd6cd04e4d39a4744e3d30bad025d39b52a19207\
        f008d9ac156c2e252dd077d82ace27b40bdc242ec26d33cc1b7ffc356996bce71f58b95eb095289b03ccc3af7dd26e253cb00688a9d811b6fcb32f05\
        4e62ddccbb88fcfc608f89f4e09f7f291256e7b773e3679a31f248f4cda01bbee4324d14aa63e9d94ffa9c99213df8b0dce5c343ea4ebc71c6e94158\
        c3df5dc604fba344430091d0bc07fcd3c24270094df8437fee45
        """,
        "PoliciesP123subsubsubCAP12P2P1Cert": """
        308203a43082028ca003020102020101300d06092a864886f70d01010b05003054310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312430220603550403131b506f6c696369657320503132332073756273756243415031325032301e17\
        0d3130303130313038333030305a170d3330313233313038333030305a3059310b3009060355040613025553311f301d060355040a13165465737420\
        43657274696669636174657320323031313129302706035504031320506f6c6963696573205031323320737562737562737562434150313250325031\
        30820122300d06092a864886f70d01010105000382010f003082010a0282010100a3d5fc0ddae1f6399db184459b6f32f7653bb2a23df796978b997e\
        759b4816965e6e1608485d4e94156ff37d1970a6605bf9e99ea6d35f88ab451fd28b6ea3c3767d0c40870cb5869c079ef8eff9c1136e4a56c9cdf9c9\
        7defab3423eecb4bdc0098407f3e919ae7aec3211dcb94ac8acc3ddac6f47bf51fa8aab545ec93a4787743c5435ec7b992987403be77518ff564165b\
        3c3eff43f2d8ad14670e12eb49550e83a3257eef77fa3b2ec0581c07c54891df6b75b14892ec52d7debf56ab7270cf8a61195f633f4dddd494261cd0\
        a4bfb161f0bb151c9273adc15454705985ddf3fbe6cabc29a0677ceb9ed1469dbf7b8829d5abd9679038998a0f4373e5910203010001a37c307a301f\
        0603551d23041830168014e9fcb65e56144e061dd132fd88606b10f8051b69301d0603551d0e0416041489201784fbacbb09d7de5e5e9e68f639501f\
        4088300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff\
        300d06092a864886f70d01010b05000382010100733fa8ee06845808ecfc173b82a2fcf0e532bf5cd994b5601560e1f79aa8eaa4fd01102b9255bb99\
        05a4859bc228144dba6da6eaf4e43e5ba63365dda170938041003ac8b1ecdb412cdec624fac5a976e4a02cd0e97fa084ecf17382f435bf09ee4c034d\
        94d2d0728350ac0e4e603d5b34b9e6665bde9c089d6cd6d60ce4434e2c8bf3a05cd4917b80a2454deb7a4852a756e819296cf4a9c7b1849b5d4d6e9d\
        3d2ef2675fc726573aebf2863ef0f72f16a7cffa98e593f5960ff7da43c8d713ada21fac2f6ddfee213f83f50763afb20b83ade2e7e01fd8f6c1d015\
        8647256afbe7e32f727776fe9c719ba2a5a705981038f637de5ed3bf3bd90bb6caa53e4e
        """,
        "DifferentPoliciesTest9EE": """
        3082039f30820287a003020102020101300d06092a864886f70d01010b05003059310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313129302706035504031320506f6c696369657320503132332073756273756273756243415031325032\
        5031301e170d3130303130313038333030305a170d3330313233313038333030305a3060310b3009060355040613025553311f301d060355040a1316\
        546573742043657274696669636174657320323031313130302e06035504031327446966666572656e7420506f6c6963696573204545204365727469\
        66696361746520546573743930820122300d06092a864886f70d01010105000382010f003082010a0282010100bef7ac79d14b82ff2f96ed2cc424e9\
        97057dee7d1b367c7da68f62847e4158823836e841d521b9ebac3ea9ea3e2f19540c2afb485de5c20c48be8f8f68a70d3fb48888512dfbe912ca193c\
        0e35f9a8a3598cf5833560c30fa6490532c097d60695475892725d3017e39ac090d013faea2a76d373d29d04c2ba12dd44dfecc974cfe460bb31e8c0\
        9882c50b221d771062f70c1d9c334c28d978aa1c1c61d53c802001e761111c9fd6149f5f4869155aeb3cd55888e456966e5182df7120526f23a855f8\
        865bf28300f843ff5b8d554979f0d75d727ab92b4bad8f8ae957fcaf0b532e778ea39d5913740c7e42f656a47db01d6ff18c781dc39ecf4e03dd7888\
        bd0203010001a36b3069301f0603551d2304183016801489201784fbacbb09d7de5e5e9e68f639501f4088301d0603551d0e04160414e3065777f354\
        12be0e352d1c5698c1cfa9a553e8300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013001300d06092a\
        864886f70d01010b050003820101003bc5c673e7be83146f8e6188f5aee6c829779a1ad2f54b94fb289de82eaef82d348adfae9a647b49e1e29130c9\
        8f85465c6a6c6884533e0d0ef9d75f7a05c1f96b10f1196ce1da63533ed12df319155bebeef5813010d266340f622784058bf32b46e8411ad3780721\
        3f4ebf48e97d2477c5b989bf60eaaf8287d325a1b54a21142c2742de4aa153a579ad8d70a093ef82604ecb0d02b9d8f81f6cdd2e5716a85d3097d4dc\
        f81102ab225ef80e165b59dbac2992f7c687b4b3a75a54889c07d60d8e9e99dee18daec4b8974da9655e9e45ff9ac91eeb23251fb3cd34484c8de355\
        40cb7d6252cd6fe03b8bf5cff96fe4ef89029f7243c2af5d7cb2b59326bec5
        """,
        "AllCertificatesSamePoliciesTest10EE": """
        308203a930820291a003020102020102300d06092a864886f70d01010b05003048310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311830160603550403130f506f6c696369657320503132204341301e170d3130303130313038333030\
        305a170d3330313233313038333030305a306d310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573\
        2032303131313d303b06035504031334416c6c204365727469666963617465732053616d6520506f6c69636965732045452043657274696669636174\
        652054657374313030820122300d06092a864886f70d01010105000382010f003082010a0282010100d022fb0e8c78d872c083a569bd48934ad8bc33\
        f3fe1ba6f95c75a1b9f6544eab293a38bfb4fd1776d781bbe12dba9ba06b819bb3a0b6c732501a0a37450db5128e1d3cea31433205c7c1db9defc7f8\
        e36f95de6b34da0aa68a314fbd2b0e596c91bb40734f3d0f6d6f48598b48006f030ea19f9412126ad5e4c52f304070ae65d63fc7e5e38c84a7ee848e\
        8cf6a67dda2a4f98c44e1a1fe748f30710c4756d6f6e353869f0304010f6f2de9f6427421b99143b5b99dc2103d11e38655d206a34b539a87daafac7\
        8de085186466a22d5b895ccda9ef4df6dcaac383d667e4e7cc036c69ff889c8d3d9991b23e88905c1ea66df2459ee083650ec071088fd553db020301\
        0001a3793077301f0603551d23041830168014d85f35e29ac1372a26ce83cc730e70152a3ae231301d0603551d0e041604140a96de04605e459ac547\
        1633b5811938f4fe0ab7300e0603551d0f0101ff0404030204f030250603551d20041e301c300c060a60864801650302013001300c060a6086480165\
        0302013002300d06092a864886f70d01010b050003820101002bbc922029f34ba37011876af8d7829f87a554904ea4734cb29b7f41051626fa29e744\
        b13ebb72f2e3b9364c70f9b06079d48c193f2867729fd2307ad6e53138f786e78a371d722977d860d566135dca3cfa4d35c3dee046a5f60e08da7a0f\
        56df048374a03488213c5cf75c940d1a337984c76199c41f79a1097b5325c2fd9c760b370f4da4a6323f28671af708720e91348e9bbbee090ee19991\
        5d9c5a19ef22df9c5a46baecd76e19873d2ab499fb888695b3ba2e7b32a4bc4d548a7098da9753647313b3c2d2925044fc82f43a3c2aa6df35169b54\
        14c8a139a32d32b834d44fc3ada86d68be4d6e3f275541a5570884914cb508823700bb39d31ab0f203
        """,
        "anyPolicyCACert": """
        3082038b30820273a003020102020126300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3045310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131311530130603550403130c616e79506f6c69637920434130820122300d06092a864886f70d01010105000382010f003082010a0282010100bee8\
        27dd4f34cdc0bcf15e3e29b32c09e7bfe051c104aba9a7c19bf9e17975cb56d3ad7cd4a84ea056a28e6e178ac6c981c53111cf3913598d9441a311e1\
        a3f49633627bafb84e38bf89263318c198423e4c578c04d73485c8a2569c1f1011693f5a5e37e73c0b66028b48fbdd5931a1e246ea7cef28071edb83\
        dc0b697b434d6e7a9b4339a9036f9bc2abfc3a3a2efb8d22d4d1d54e0543936987dc741b3f38760b7a76088ae13eff080e9c5971d90490068c50af9c\
        cd7b77384327ab37ab292399f1457176362d26839e0e0d8fab4a8da9bc16de55cbebe3cd1ffcd4eb77ebdcdab3e5b79f1f24d2e36d4e94420af05b54\
        944437576fc905010d765ba0c17b0203010001a38185308182301f0603551d23041830168014e47d5fd15c9586082c05aebe75b665a7d95da866301d\
        0603551d0e04160414bbc9dec81c95e742e290a28eae035cab24607e85300e0603551d0f0101ff040403020106300f0603551d130101ff0405300301\
        01ff300c0603551d240405300380010030110603551d20040a300830060604551d2000300d06092a864886f70d01010b050003820101003d7520f04e\
        8176a58ccc3902f9805c12c62cfc78ce15ff5264f9ecd956dd8fe36c36fa33182566bfd8b17c94a3c36edcf91da9b3bd9b07f37dc98bae7b87add4a3\
        b9dda3951d55119cfeeeeccf0cfccff3dbbec2303451894a6a11ef8054d179d519e4584de98ee2c8fe5be88ab819be806e124bab9f5dd115d1b153a1\
        800581a34c533b9b387bbbe1cca1c240b1e44db0f583f1cb5b469eeda15f093df43e914f5210477f0903e6d756ffca9c7a36ecd1fa5e81a895b4ecf0\
        13afd1c24ba1e300e8b335d0268ef23ac1721ad9fbfa8add3373d2f34b2e574d6aebb0665b633a17aa005376a06f882eccc0b0ff777b17e3b0f5ded0\
        ab90a369b696dfc19bfce0
        """,
        "AllCertificatesanyPolicyTest11EE": """
        3082038e30820276a003020102020101300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c616e79506f6c696379204341301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3069310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        31313139303706035504031330416c6c2043657274696669636174657320616e79506f6c696379204545204365727469666963617465205465737431\
        3130820122300d06092a864886f70d01010105000382010f003082010a0282010100c28b470033b9412d3b2fd5e3b33fad4a5b3e2303457ba15dbadc\
        0cdf9eac782b52b187240e45a63981e8f4582fb7d1d66265fb2191083aeab8d687904a22894546a6e0b9f63054220b89af8e993eb020e1763359efd6\
        87c253083b9b0ca11595b37917773e8a1f0df1a2b142919664f9bf09668c96329206065ec85cc337896b02f4187c5791e72bd1435ad96d03e2de62e3\
        5071b4270b1a09b3d84afdf2bfc5d2c9ed4d10d49a3da0d0f47fc2ccb7d42a576f90d0a7666785688e942a46aaafb44cbeaca6748a528f3fc873b7d1\
        f7a659810cc25f710f679938ab26930e0bee2c2be532b615987472de88fc5c791bd153f5cc4166558cb1f203355019341ca90203010001a365306330\
        1f0603551d23041830168014bbc9dec81c95e742e290a28eae035cab24607e85301d0603551d0e04160414fd31eea86ff238483f8c0344cb0d07666d\
        abd8e9300e0603551d0f0101ff0404030204f030110603551d20040a300830060604551d2000300d06092a864886f70d01010b050003820101006a50\
        a90e5c5994bae2c8184aa742356ee0eb1538de96c722ab3437105e7cc698a0745c9c164a659e7599eb3184b1c1a8e4262597c41a65150c9bdd39f0c3\
        3764a19a23bdb19855aa43d9f8f32edccd6135c9ee87234eed79e598a2b35970296acbcc8af2fda8ce9935ad321c42d8dac80a128df2fe92f83f195d\
        e6eb0d1fe74189bec5ae112f099ce038a65c7c2e9942c92454389dba1b4f95133c151b65c25ad6c0b3c43ccad87bdaeda86a3310e292ec73fc496236\
        cf39212192b97555d852927ea11018b4b98aba220027e3d8856140c0d62dc9a7ded4fd7ae2d8de4ff26d1c018f439a20cdc7a59b3464f140c6f86fd5\
        fcc5bdc2a413083ce4091d5c166a
        """,
        "PoliciesP3CACert": """
        308203933082027ba003020102020127300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3047310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131311730150603550403130e506f6c696369657320503320434130820122300d06092a864886f70d01010105000382010f003082010a0282010100\
        e074d9daacd0a58593cf663afc0386fee0eac9ceee21cfdb96d0c3d21fb483773663570ad9ca2ebeb4f04a14bc831723daf6bd9bd11d32e7b1e50934\
        9227a41a828d996a242802b14e655e53c7c081c3f3ecd2712e3b05e185fb09555e078f8961e3b04fd8bee03eea43426365f9990aac4922a58aa56fd4\
        d42e37430321d93bc9dc42001702e91ea42965a9ee80d2592e37f92699ed8e7d5d2c502f934f3a731dfb74d9f59ec173cb8a4ea7349f3182b6d2b1ca\
        d151adc931dcdc0311e268e6ab648ebf95eb9f1dae238d47371939047bd7ef8e53c12dec501316453c361bc0cc5d3cb51e89d9c5573ce065835bed38\
        452a603e887df489f3f313d34cd393830203010001a3818b308188301f0603551d23041830168014e47d5fd15c9586082c05aebe75b665a7d95da866\
        301d0603551d0e04160414d805ab2ca08bc392dcc6ad6a3fbff3c698e5dcfd300e0603551d0f0101ff040403020106300f0603551d130101ff040530\
        030101ff300c0603551d240405300380010030170603551d200410300e300c060a60864801650302013003300d06092a864886f70d01010b05000382\
        0101005d70bc439033c0bc2c0b29edd75a5aecd978235e43cc477aeb5b5661abd98f9a34387f9d29dbbc90645a1f97c98b8b61d6859d27957ecbb385\
        5e2be7c4fe9f64c672d022612d98680a6d4eef2e81b0ce0f30e151819ee43cd828293693f6d3261974c90ec1bec7da61fd1a38c4bfd901d4443be7cd\
        d2bd8b9b24d9f33b9dd43f26578cab580d3e1cb8fa3283deef8c392519e32356cba7fa57e91c39130a1834aaca8cca7556eb40118d9949d2a07733f5\
        b559cc9f45ac96ec6ecd06cb319fd9ceef14f87106b013ef9d85b29e2b10959b31aa5cf874ba83d45b97bf5d86131c504abd406c124319c6598360ff\
        41b0d74f7f6560a9e3465f9427d0c793ef801e
        """,
        "DifferentPoliciesTest12EE": """
        3082038e30820276a003020102020101300d06092a864886f70d01010b05003047310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311730150603550403130e506f6c6963696573205033204341301e170d313030313031303833303030\
        5a170d3330313233313038333030305a3061310b3009060355040613025553311f301d060355040a1316546573742043657274696669636174657320\
        323031313131302f06035504031328446966666572656e7420506f6c6963696573204545204365727469666963617465205465737431323082012230\
        0d06092a864886f70d01010105000382010f003082010a0282010100f3744fbc23401846520b79defa044c95f0a45607ecb4b047debaa750e40d8fec\
        4d8184ec3ff1c71c6bcfc14fd013d4bdc02771f04ac019042748a811ced68e0cfdbe7689a3eb73271882dc4cf56915c470450d098c9b029572e21580\
        a0a06a169dec499263ad9f7b8736248a10891244dec0c0e09c4ed1bbc593b7526349aa65299e4e6a361d85d2c6bc44883a91463046c0e11969b691de\
        52337c4d4e5ad84d7cbc77cfc8eb39b59cc3dc7f599e674aa2c9fa46cc2430ed96ee030efa79afa3805f0e7a665e0c0ccc1cc35684bead6ecc195c0f\
        78c34d573ee1f546250588510d271e02317c0d385ebe9ccc0187ebe3e8359667719954f40135d9d4e625e8510203010001a36b3069301f0603551d23\
        041830168014d805ab2ca08bc392dcc6ad6a3fbff3c698e5dcfd301d0603551d0e04160414c36f8155ac364ec458a060c0bf2296c85dfb93d5300e06\
        03551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013004300d06092a864886f70d01010b05000382010100a306\
        e2235662ba32b72f1cdea6b3dfb19d5866e20d0121210eb126ac72928359a22ec3fa2c646c7e0ec53de9181e34ee283ce331faad21d3814ac687e819\
        9eb356cc3258d6a51ce8d0dc987e159285f45e91a8c6a7167b717d595f47035647636e0e6bdc0f4e0dd2ae3760f55eff78c7bc2a239b00c1b2d7dae0\
        ae688f5f536b86c60bf84efda9fa7d5298f0ad2af8616c10a3cbf3c701710a501d15b2b479e371afcfe49f8fbd43cfb3d91f4becd329294e274ac65d\
        a3370906a3ec99144a0e36c1c4a420d5d79f56c71ba745a48bc78e2fb109613d28963c7940c435a371d40f3b18190f3831f27b7c290b713da4429451\
        f5c17be37ab40993189782405d3a
        """,
        "AllCertificatesSamePoliciesTest13EE": """
        308203ba308202a2a003020102020102300d06092a864886f70d01010b05003049310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313119301706035504031310506f6c69636965732050313233204341301e170d31303031303130383330\
        30305a170d3330313233313038333030305a306d310b3009060355040613025553311f301d060355040a131654657374204365727469666963617465\
        732032303131313d303b06035504031334416c6c204365727469666963617465732053616d6520506f6c696369657320454520436572746966696361\
        74652054657374313330820122300d06092a864886f70d01010105000382010f003082010a0282010100ba89e77cdf6de1d74f67e89adba4559844ec\
        2ca821872b828718cf3b37b2d104d352f33baa91c561d231577dc6ad0a3a03b805aa11dd7d6c80934fc19de4ed7fb34ccc456906180dfc02e26c5445\
        fa0b60fbdf8f4440813814c4e3f167dcd4d57a2d1bafebd8207ab7fd2d589897db693ef920c2f124b7af8c1688120d59002f1ee360727610fac8ebdc\
        9510ad41a4e695530f005db0d7ac578ac1e13a521d926a13bd550db2080ceec7e9dcc87badd52c520653771ee537b08e118228fa2dc853c62a39f7a8\
        9e89f0cb13d1f69faf1c209abb4e38e50aae271aba04188820506ac8428f6f0db2d1ae6d5d6bbd1c0aa4592643fb5a09cb5e7fff0f1d5ae887c30203\
        010001a38188308185301f0603551d230418301680148c280ada0d091462ee3d3d96b871931289eae863301d0603551d0e0416041415e48d88f4515a\
        b661092e362b46197710d9a86a300e0603551d0f0101ff0404030204f030330603551d20042c302a300c060a60864801650302013001300c060a6086\
        4801650302013002300c060a60864801650302013003300d06092a864886f70d01010b0500038201010079b520ff66fe49ccbe9bc2e8173a551a92cb\
        f3532c0c7f85b7ef74b9bd26dc13e62e1cba33ea4be88df0e2ba223aa7676e891c35689428b57ed1a191d13f9f2f0ec79a196d68e46e6474d900f66a\
        dd7d46c114bcd2bee43c12430a64f9b1fd03af1320f5ed2da4948abb7510ace364f03c87cfae2eeb0e2d960ef4d9f76bd9566fe152e552d2e4c7670c\
        3f030af99289f8504ad3bcffebd12ba0675a91f689a8c03c496f953b2aa0fa4a14a37e4352fd67fedf3f0da13bacdbb1dbdf088b52598fcba6b55988\
        7ade2c1c1b887f96389e6603289c6697ec4e9882768d77c06f4034566a4683849809c5131f8816280ee83c062789ce2595c51e33bd5118aceea0
        """,
        "AnyPolicyTest14EE": """
        308203833082026ba003020102020102300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c616e79506f6c696379204341301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3058310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131312830260603550403131f616e79506f6c6963792045452043657274696669636174652054657374313430820122300d06092a864886f70d0101\
        0105000382010f003082010a0282010100ca578c7d612c62a22b8f790ee781dd0c770950527230a57fc34de53e663c705174b83331d19fcceecdb18f\
        ec37d2ea59b1f51329144d1457ecf2a3afe25da786812608a03a0ffa65fea36172d5cb4ab098c39aae36552b3838e2ac6069b8915bcb851237c4f763\
        fcecc1dfc6ae922260069c816ba77fcbd4684d275189b135ca3808ec6799ab539ef0be94e09c074c31b81d765ed5c1d844e3edaf47dabceb0eb11384\
        bd2708386ea7ccdb5c742832c8771138304ca88ee1bb1b907607540e4d6873bba917a1ff4472c85a72183d34fbcd1d49e7ee8b12de0e1bd8ca076fd7\
        33c15b4d1d0e61c83982900730d7d6a3360b2e897235da3f3d4cfca2cf4df53f410203010001a36b3069301f0603551d23041830168014bbc9dec81c\
        95e742e290a28eae035cab24607e85301d0603551d0e04160414b1cf61c978a1a182d99f9e480530d6f539cfba67300e0603551d0f0101ff04040302\
        04f030170603551d200410300e300c060a60864801650302013001300d06092a864886f70d01010b050003820101004f06958f6dfab6601ed2cb1751\
        151b1897463cf09bcb44a99e8e60ab26550f7ad23155deb81cd26b72b82eaac5ccfe25a7f94e19de5c8d4b48060d491acee2a2e72a16a2716a76bce0\
        cfd7bb73b1d8f4da0b7dbd1cddd3667e597d6462c1f7bed71563883e3ecdc2b7daa207ba2ef8f2513fe14f542a675697d833863b0b9c0ba1e83b54b7\
        b8342e5833b966f56b2cb3fda327697779df1ed06ed52d38a86d5f674039f1860b853d64f888995f7e7184db4d0ca6e20903eeeae61e379cc0050b8b\
        f9ee528c3ba338f547243787a610062e0a5b148bb9f8d90e4976f1773ad7f9d965ca27aa964c9622e10f1d66bd492351454bf59104aa77d38dfa22fb\
        0e294b
        """,
        "UserNoticeQualifierTest15EE": """
        308203fe308202e6a003020102020128300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3064310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131313430320603550403132b55736572204e6f74696365205175616c69666965722045452043657274696669636174652054657374313530820122\
        300d06092a864886f70d01010105000382010f003082010a0282010100a44bc9d1fc204b33adc13c801273f1c864b516ad0ac44d9783f864917c90f7\
        7619ecfb25574abb8d4b634921bf4627d2d653be7db87f798cc1a5026165b5b740c9ddda0193eabc06268bc66909b4b9cff4a0e76eece973c7185563\
        2d62ae2bd08df465321f47fd749da7b904d91126c42d9453d86f463a768f29a35eb7d8e59aedf2914fdabf550da0b3a827fffc857461dcd69e23a73f\
        de2f8dd9e4c3dbab78229905f9ecfbc71f542d38f0df10150490c92be8b3d0a75f65c563eb96a13049a1599441ce7d6a2e16e85672bb711cc236a5b3\
        5c5f9b21546dd384da678da56862ea3cabf77092bb29d458c6df604553579ed8483f453c44e0e100a94178000b0203010001a381d93081d6301f0603\
        551d23041830168014e47d5fd15c9586082c05aebe75b665a7d95da866301d0603551d0e041604148fac8dabb7bf1c869dc0bf9344c94933a41a0fc7\
        300e0603551d0f0101ff0404030204f03081830603551d20047c307a3078060a60864801650302013001306a306806082b06010505070202305c1a5a\
        71313a202054686973206973207468652075736572206e6f746963652066726f6d207175616c696669657220312e2020546869732063657274696669\
        6361746520697320666f72207465737420707572706f736573206f6e6c79300d06092a864886f70d01010b05000382010100a1af2078f52fc15579af\
        e7d4e53f3269560c96ecfb2d7167da297ed06dff8583779fe74380df7fb4a93ddd433f8b8d4d1ff0f30959fadecf5e7f8b3a2173f6193d8dac4a2279\
        cf1cef3c696256a0de1ea9c94d473e9d64f4c9e8219811d9344a0d552549bd26447ac5cb0a635087d837055674da3c777510df4457ac6b1b53219b7c\
        a5acd176657bd1a5c9953e727f402216c1f3ae4f35f2e9366d38a98d970c184c6057cba66e78db9343f75103e78511a61861ff18dcad2f5c4ed1bafd\
        76dc2ad0134358c10b4ff05afcb85e6e8b46d5850261d778df467e0712a4ee09308450037646e297ac850e6811b18498c273a956a983acc8af56f2da\
        a94a3382c5fa
        """,
        "UserNoticeQualifierTest16EE": """
        308204753082035da003020102020113300d06092a864886f70d01010b05003040310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313110300e06035504031307476f6f64204341301e170d3130303130313038333030305a170d33303132\
        33313038333030305a3064310b3009060355040613025553311f301d060355040a131654657374204365727469666963617465732032303131313430\
        320603550403132b55736572204e6f74696365205175616c69666965722045452043657274696669636174652054657374313630820122300d06092a\
        864886f70d01010105000382010f003082010a0282010100ba56de11beceeef71169cc9c0bafda8a703e817c69a1ab195c152853e1be7a8e5de720a7\
        b3267d15282e30cdefddba9cd931e41f166adfff5cf7f302c0111a8bbd004304ba12dbf318620693b300c3973c8168bcb2620730c3d8d59a9cea7423\
        16bd6ac64fc18ff9d650a7aa321096b3a4baf50d48b2628dbb02d83bbfc38dc2b073d8e08945d54dc3429e46f350876304ce3b8ecc97ae93303f8ec3\
        ddd3184c0f5bcc18ca8ff7cd2054b780bbf826a4eeef9e4bc550638e3a60ecab7c10c5c34ab35c8b967256219d7e2b7077e177314d10d50fdf9da762\
        429a004980551c3c74b1ca701d2b7f8a6410cf4d917e8a39710e924b6455bd7859e81e187cc9bdf70203010001a382015430820150301f0603551d23\
        041830168014580184241bbc2b52944a3da510721451f5af3ac9301d0603551d0e04160414020eee203abfeb16e52dda6aaa27ec74c7cec380300e06\
        03551d0f0101ff0404030204f03081fd0603551d200481f53081f23078060a60864801650302013001306a306806082b06010505070202305c1a5a71\
        313a202054686973206973207468652075736572206e6f746963652066726f6d207175616c696669657220312e202054686973206365727469666963\
        61746520697320666f72207465737420707572706f736573206f6e6c793076060a608648016503020130023068306606082b06010505070202305a1a\
        5871323a202054686973206973207468652075736572206e6f746963652066726f6d207175616c696669657220322e2020546869732075736572206e\
        6f746963652073686f756c64206e6f7420626520646973706c61796564300d06092a864886f70d01010b0500038201010048328254fb3c5fb1a8e3df\
        9167d90fe07cedf48e0dd94ee473c2a99c92962c7722b9091cbe3f69c3000d8e26638ccff96f1d51ac16b3feae776102567d9424b41ca73a3d9fdca4\
        5d2f7a8f07628491b87203a26fb4f63d49340a2194d6490f047994c7ca025ea30a177c52bcaf347d765d072c60de8d59d8c1b4c71aa893b48d27d621\
        16330d9792a881f344898f6db13ccceb33d356a5348925125c25bb3d010f02e06123e2dea5615a10f76364137bad11b32bcc3c6030811b977f3bf7bd\
        d4f4cc3b936d8e69621e416ef17906bbf5813c73b1f6a1fe2324c4ac4e89eaf52b599db27209ab7fc02977ada6068a5c478f3163d5f769c13b41c76d\
        8047b9fd49
        """,
        "UserNoticeQualifierTest17EE": """
        308203f2308202daa003020102020114300d06092a864886f70d01010b05003040310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313110300e06035504031307476f6f64204341301e170d3130303130313038333030305a170d33303132\
        33313038333030305a3064310b3009060355040613025553311f301d060355040a131654657374204365727469666963617465732032303131313430\
        320603550403132b55736572204e6f74696365205175616c69666965722045452043657274696669636174652054657374313730820122300d06092a\
        864886f70d01010105000382010f003082010a0282010100b60c7f18448f831f9fda24e41b36b2888cdc40574f1e891e5f9c397bdf39abd398040190\
        47c2f7cf5379a73a0d2bb29dcae2df4c7ff9ca653d17f4c07cc8f355e8c5ba88d3d2490c60a9f45a14e973b94be370deb080cb7e9995c4db1e2ff01f\
        3f9db03f92967f32cf792d76c4ec1592461893ead7042b32e166a3b7b091fce81855566aafe9787a83195c2f1091b473a6a60c46c3c32c30e358cf13\
        add25639c9b77d2df7a604c02186a286c81f20f440315eb16d38bdef46799ea8d642e4352b376f51ef4551f18d7940f26e63894885734236cda5342c\
        ad6418cd6f417129428e21820e2d353bcb6eaf4eb6ba4ed5eafb71414f8b0e5daf5be7ad419c74ed0203010001a381d23081cf301f0603551d230418\
        30168014580184241bbc2b52944a3da510721451f5af3ac9301d0603551d0e04160414fe2c81315cd2339d836092d5f4b376290c67262d300e060355\
        1d0f0101ff0404030204f0307d0603551d200476307430720604551d2000306a306806082b06010505070202305c1a5a71333a202054686973206973\
        207468652075736572206e6f746963652066726f6d207175616c696669657220332e20205468697320636572746966696361746520697320666f7220\
        7465737420707572706f736573206f6e6c79300d06092a864886f70d01010b050003820101005f0513bb8f5b24ebffbfd371cf9ea6bf13af78bcc76d\
        1b2fcafddf0ade6751b8f4dcc4d713da05bd56757243cacac2bb599f4a168de8627e7bf3e4324222b13c41fd37918d6b6c291c0ec43df352db838b75\
        d69cc1a86011155ac07f3cde88a63543d100ed03dba58bc1440350b125e40928c4dc13ef1ddcffd5965e3fe92fccd49bfafad73acd0c5c0e5e026cfa\
        3abf5b39a93e5ce503652f250ab98423a1911bc0a87bccf2e1801b3f2eee3bb65dbddfae4121060e5c020c2b6a40fd07dae5a6342b2d740647a096e2\
        45ebe932f8857bb3053ad620a49844c2098adf034b0dc68f8339efe6a0ae1f7efc9fa8172f92afd1e84177d2dc58fbf88d9b9add0405
        """,
        "UserNoticeQualifierTest18EE": """
        308204d4308203bca003020102020103300d06092a864886f70d01010b05003048310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311830160603550403130f506f6c696369657320503132204341301e170d3130303130313038333030\
        305a170d3330313233313038333030305a3064310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573\
        2032303131313430320603550403132b55736572204e6f74696365205175616c69666965722045452043657274696669636174652054657374313830\
        820122300d06092a864886f70d01010105000382010f003082010a0282010100bcf00842b213bbd048267c9d0ba0900f684c947c91d43a4d3eb921e0\
        4310be4d747835951960a35e1b073dec29fcd04deea3280850aa4e22864b3a60385f0e44640f5f64d9a64fb708cc08c35d426fe8ecb4dcb710fb628d\
        151508439779cb67bf22792466324d56a571729b7c0dd2605649ccb98524e64a83fee7fe2fcb780b9ee2123d0a94140c82c5c66b8bcd569738748f62\
        ac395341508f6687d2721164e44938d58572fb00f10c75b9f7f3a9aabed57d724e98537407167a3535b75665d2e3058c57b653762fd83152556ff6f9\
        d2e08293f257b45187955cf8e784fef8379c8fdc5fe9b1720b3346257cdfd1632d4b2b9756a4f58d6b02a3f846ce8f0b0203010001a38201ab308201\
        a7301f0603551d23041830168014d85f35e29ac1372a26ce83cc730e70152a3ae231301d0603551d0e04160414e03b08f21c1a93a8e68c012a09766b\
        0a6f056871300e0603551d0f0101ff0404030204f0308201530603551d200482014a3082014630819d060a6086480165030201300130818e30818b06\
        082b06010505070202307f1a7d71343a202054686973206973207468652075736572206e6f746963652066726f6d207175616c696669657220342061\
        73736f6369617465642077697468204e4953542d746573742d706f6c6963792d312e20205468697320636572746966696361746520697320666f7220\
        7465737420707572706f736573206f6e6c793081a30604551d200030819a30819706082b0601050507020230818a1a818771353a2020546869732069\
        73207468652075736572206e6f746963652066726f6d207175616c69666965722035206173736f636961746564207769746820616e79506f6c696379\
        2e2020546869732075736572206e6f746963652073686f756c64206265206173736f6369617465642077697468204e4953542d746573742d706f6c69\
        63792d32300d06092a864886f70d01010b050003820101007f1c8336085d49bce0c63fe639b16fbc49274f1e5c8d12282fe09b3fc71c186adc7f025c\
        6cd11c670964cce4a89848eca113b0e173eae9d7990c2fb1f4c72760a607c2defc7284afbab82e7ba62abc381ad7bf39068ccf709a8df624caf1b69b\
        70e7969e8ed93d16d412a3457e97ac49f52d463068161e06f98ae09de58e467bd26454b70b3e17d21df27a2d1930d74f2bf664b77e50ca62eb3f1afd\
        ac023339ec1a5ce1f7dbec7b6cf82e7ba1614b3e276bd889428cf29c4b0fd4748a45076f9b6135d9962b139f611bba766ea57fa5441247c859367259\
        2140b6237b05724f764ca66c7676101efdcdb8297be7c4bb3b77179c5e37ea0a8fdf528603381c54
        """,
        "UserNoticeQualifierTest19EE": """
        308204eb308203d3a003020102020129300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3064310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131313430320603550403132b55736572204e6f74696365205175616c69666965722045452043657274696669636174652054657374313930820122\
        300d06092a864886f70d01010105000382010f003082010a0282010100f713f30f990ad6b81d45c2251dcb7f58b61dff1828834012b51c6949464444\
        7c7e6a2cb5e85e85e47537caa0a333ee37ad953c1faa1eb5a107001ab53127ed6e5c516867baf1dfd649cb9587a2a87eff4295170547cd99438f1ea1\
        45d0c0576c121f709003ae897869ba0bf43ab1e20f85772ce4d88cffbc757fe81a03a38a41b1723e112b86fc2de93dcc88981d9c04d79de4f6f39684\
        f444711b1abaa4ca8b4f0087eef9e50cdabef3a72beea5f0471aa09eb4b22999ddd3683669545b4106c37bc19826f9fb15e254aeeab7de71a362852e\
        72af2d6aa91669512f94073aacd1e35cff5b1540b7ec3b7fab4e4e0dcee0d2f1d0be48152a470bbc8a2bf061490203010001a38201c5308201c1301f\
        0603551d23041830168014e47d5fd15c9586082c05aebe75b665a7d95da866301d0603551d0e041604140d4d0a933b91e0cfe027d71e375b017e029d\
        e99b300e0603551d0f0101ff0404030204f03082016d0603551d2004820164308201603082015c060a608648016503020130013082014c3082014806\
        082b060105050702023082013a1a82013671363a202053656374696f6e20342e322e312e35206f662052464320333238302073746174657320746865\
        206d6178696d756d2073697a65206f66206578706c69636974546578742069732032303020636861726163746572732c20627574207761726e732074\
        68617420736f6d65206e6f6e2d636f6e666f726d696e6720434173206578636565642074686973206c696d69742e2020546875732052464320333238\
        302073746174657320746861742063657274696669636174652075736572732053484f554c4420677261636566756c6c792068616e646c6520657870\
        6c69636974546578742077697468206d6f7265207468616e2032303020636861726163746572732e202054686973206578706c696369745465787420\
        6973206f766572203230302063686172616374657273206c6f6e67300d06092a864886f70d01010b050003820101006b2c0dbeb90764fb7f64672544\
        1b89ef61480c07e52f493218897abb8f8e75a9e90ec0c355ef7e6d2d2aad582ceb486558ad9d6d1958274c14dfe4ba9c0dafa53d52c419e575854c76\
        0e77211963f3f1664bb495caea35641b8c19953c7fc514799a29623ed830a5d918b147fd1fd3155263296b03ef7f9b3764db9b138750c63c0de6f379\
        c5e9ae0eb6dc3b21985240ecfb12f11ab906bdd8a48153942115cfe2ed04ae1f6e4d75f0bbf6502baca0b0061348ee9798a2334c95048de071ce968f\
        0bf9c49a58cf0651dbebcd210369e779e5bfd8737e8663e99b44bdb83bf070830d41cd1cdead7c94336b8402da250d50f0d05351e2f87d09ec0a8b18\
        4b2802
        """,
        "CPSPointerQualifierTest20EE": """
        308203ef308202d7a003020102020115300d06092a864886f70d01010b05003040310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313110300e06035504031307476f6f64204341301e170d3130303130313038333030305a170d33303132\
        33313038333030305a3064310b3009060355040613025553311f301d060355040a131654657374204365727469666963617465732032303131313430\
        320603550403132b43505320506f696e746572205175616c69666965722045452043657274696669636174652054657374323030820122300d06092a\
        864886f70d01010105000382010f003082010a0282010100c615b5730b963522c3c5dcab3a2c6924ce345f0569b29b85a4519aef74e2c10b39f01ff7\
        8bab5f706ca0c80026647606a152a322ae4bbcf6e2acc4e709843802d3d0c238b402e40d2a60b048002363c58f4fbde64af004a6fd42eaf856abf3d8\
        70d6c7ab53c7b2db03f95ddd5dcfec2ef0570173c511b0fe9f2841a4845e07e79f67e7dc2c3460df8b61d867b33ead3b43b3ac44e1cbfb7e490eab4c\
        4cf89ba6c35248c1136bc07fe705b48fd3f1a50aae7f1d2c54fa525edadc2bbb67d1d9618705ba5270df3909f55f016a9981bf510edf294fee207d5a\
        5504c003b1a77a66785b45c5670a1c70e3a20daa4d9a531f308b38261964a54775b938a70c60b33f0203010001a381cf3081cc301f0603551d230418\
        30168014580184241bbc2b52944a3da510721451f5af3ac9301d0603551d0e04160414ee42d00f5a76a9665688c18798adc44e48bdc3e3300e060355\
        1d0f0101ff0404030204f0307a0603551d2004733071306f060a608648016503020130013061305f06082b060105050702011653687474703a2f2f63\
        7372632e6e6973742e676f762f67726f7570732f53542f63727970746f5f617070735f696e6672612f63736f722f706b695f72656769737472617469\
        6f6e2e68746d6c23504b4954657374300d06092a864886f70d01010b050003820101006a3f1f4da61ce49fe02ac0b402b73df425a11387690f86a298\
        8d2ee75306c7cd7cffcf1793adb43b7d1cba5066bc73587252d9de90a67b63c4ff70d02f96d4fe9b15adc9eff9f186d2052bbe45d4c99896485dbafb\
        647143c190ba81c330bc8b8e7b99c64689ba631b6199c8b3ac243b9ba1f456a93064b31cdab28f2b0f6dd8c9a450c1e0c4223287e15ad31ee3be46de\
        e1c50fffbf8246bf6d4fb9be2e1ffde1160d435eb320dfc60999c7f6ce2c8d02e73a218c438d5f6bdcca9e06b3a52e1f32bc573c673e36016356b93a\
        a99f8d45abf372440f106a0866b47ef22e061717e31734c3fab19488a1dbfcb3be9fff8628985cdc487222e1ee951578781d86
        """,
        "requireExplicitPolicy10CACert": """
        308203a23082028aa00302010202012a300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3053310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131312330210603550403131a726571756972654578706c69636974506f6c696379313020434130820122300d06092a864886f70d01010105000382\
        010f003082010a0282010100f3da4d8579fe8d4c46a5e275fe1fa20250e807919d57c0e8f705ac8fcc7057ac31f10022ecc2cfc634bdff3cc29a676f\
        bfdb1afed3d915839b6d4698f150ed42892c40ab56e7b3998320094db523d6f57a54f0c1539e7114e59a23fa5eb223b5faad57cf1b39999295a82857\
        40c231cc461b375a297fee3cb6fb0ae1c38f2f1fd042e10b134abc9e7a0bf1e3e8866fbcad312db167afcc7cfe3c4cb09dc486fb1bb74970bada0066\
        d088fabf8d7bf3f0b24ce8689b6c1753b280a30a24bef471f19a88d964bd02b8abdbbf1f1f30ac76361e0429f26c9c844be95d299e6dbc034b87c6a6\
        0bc968521b68056fc7bc0585ccec8482e716a8c987d1d5128832ded50203010001a3818e30818b301f0603551d23041830168014e47d5fd15c958608\
        2c05aebe75b665a7d95da866301d0603551d0e0416041419f34c04d15fd58047f3f8342c1181e498cf6b9f300e0603551d0f0101ff04040302010630\
        170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300f0603551d240101ff0405300380010a300d\
        06092a864886f70d01010b050003820101008b492baddb6bb5c761eb2eb894c8b459e08fe1020b87bb9785c784b71c9a7c900a8b40ffb76bd0e79a0d\
        ac03fe667213d2338104e134704ea4c887126bcdabbcdbe32d1e9f3ea121c97b44da2e5d65b241c3ce3b8cff75532059e10680e23cc987f733e35534\
        191bf574f7f4485ffd59cb162999eaba66d967f346ed9bb5409ac5d7e194d7bace5855320a774197191add0549493ccbc615f06f0e766225ef2c9426\
        ee6c05f4e4ee0d4d9f7d9e562ae39203bad7ba628d500a8377f53a96f0700a1165afcb00a9b5c773187866a6e839a4c3c6f050f6b2eb8cab5cb80f4d\
        eee74616366bfe7130a87fadbc9826b855f44e487d807f4065ac7fcce5998af2f49d
        """,
        "requireExplicitPolicy10subCACert": """
        308203a030820288a003020102020101300d06092a864886f70d01010b05003053310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312330210603550403131a726571756972654578706c69636974506f6c6963793130204341301e170d\
        3130303130313038333030305a170d3330313233313038333030305a3056310b3009060355040613025553311f301d060355040a1316546573742043\
        65727469666963617465732032303131312630240603550403131d726571756972654578706c69636974506f6c696379313020737562434130820122\
        300d06092a864886f70d01010105000382010f003082010a0282010100d55f408a967e32cedc4f8c5df41522f52972b21bed260b21af61a213b6e63a\
        c08c52118e7f831e65972a635acb641492ba6392bed9a787ccfcdcaecc5dda3837986e7858e1297438273b2c7d08f03c063595999c5c9f32f38a4485\
        eba2289e2c089a4a414a92bebf3a2e3bf6a20b69040ef2c7e72c26c2d1e15b97d8513f266b0ee9cc911b13565c422bc3371ad72f47de3ba9de44684d\
        76ce77b42f160c54a0b5934a90db0f4fe4ba14b333b3475f2c56e0db55878c9f4c686da48c7d72b8a2342a65c9f916ccdffbe78093e623320bc7ca4b\
        fa8e264424a62180d6db859112c61a856be2b2627e627fb16315128d8ac0ab0f174d3585cbea410c9a280856290203010001a37c307a301f0603551d\
        2304183016801419f34c04d15fd58047f3f8342c1181e498cf6b9f301d0603551d0e041604146e18a661240f68db2e0611962637afc978295606300e\
        0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d0609\
        2a864886f70d01010b05000382010100e91c01e4b2ef9f208e15061ebf37fae00c83be74f71bd81529b24ef89cf5be1312351375d629970678cc72be\
        8d148bb0ece1f37643efab957069f5d9adc56c58fb1a6602de8df8d3d72259679f692674cf116c366bc707863792df1e1268f391c93f2cb36b8b9486\
        29594f758101590882bf174afe337a6005a96c80123d26cd3624835182d73455a169156cf3e4606841f0c985bbd481ce67ea968678e6b584142faba0\
        9422dc20698cce4c57220528ef4bad0b90db4ed51854367a8252dc6bb554427112d46d2803ce7f9e891155dd53c5b28e781268cb145fe488d16d6e8e\
        2202f15188c59b1179301d29ecb1e32244ffe6f672fe5111a1bce1e38408d3fb
        """,
        "requireExplicitPolicy10subsubCACert": """
        308203a63082028ea003020102020101300d06092a864886f70d01010b05003056310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312630240603550403131d726571756972654578706c69636974506f6c696379313020737562434130\
        1e170d3130303130313038333030305a170d3330313233313038333030305a3059310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313129302706035504031320726571756972654578706c69636974506f6c696379313020737562737562\
        434130820122300d06092a864886f70d01010105000382010f003082010a0282010100b743a3a529860eec61e4fbef70c46f1469ad6f44e9cef785e4\
        0425f11af6dca0493dbcb4cf32b5392c335e6f66f98eca85527cabd95b2936ba958ec7ed4969f7e6c6c1c98f4abcebf1b557bd08a29b42c9ebff1767\
        f1e01b5b3d7ad32d72cdf4e02a0ba0dfa6b0029afe06bdef2ca02be3ea51c85a0503face3834e00af000c3b916a92a35bb8d71dedaf6b6bc615f92f2\
        b1042ee19026b9480ad055bf195125542dd7aa42448fb7fcec2009d5426f25b9265f77f083664b6c7dafe148a1c158f5af03a6454cf99abc5533a42f\
        0a470198ffa0c574ad3a95a96fec496eb07c8dae97119f44d6666f9fbcf4b5577f30ca768ff16f3c0bc85f978ad2313fad58b10203010001a37c307a\
        301f0603551d230418301680146e18a661240f68db2e0611962637afc978295606301d0603551d0e0416041458504f0ef2fe7224a4d0773fa0962c77\
        b524e821300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff0405300301\
        01ff300d06092a864886f70d01010b05000382010100ce541fcc118488d49de09142fb3da3e1b67728d9daf4ce7b6161ecac98e3cb67541d16067fa5\
        67ea126add8f72812a18b7876f4c5e88e7534ad1be088301b0ab445119beeb09bf3bd31c143caeff358010d760a997d8c106bdd712cfc3f999fa9ef7\
        486aab46916239c992b5a21ac7b8a9eb207db2653d7885afa899d1bd637af54be12218f2c5aac660cdef50d0b8bae86866ecdead4a19f97e12d65f38\
        6b47ab91b1a61f76cb2c6ffac6d4bd8f222b7d33749243eeeb7d5ed7f1c8087815c86cc5c61cca536c039642ed5aa1a4ef566ac4907f859d064bd05a\
        164da4e4b4bf25cfebd6f8e85012b55643b4527d3aaa25df6b4243b1716b5a232dc9ca811731
        """,
        "requireExplicitPolicy10subsubsubCACert": """
        308203ac30820294a003020102020101300d06092a864886f70d01010b05003059310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313129302706035504031320726571756972654578706c69636974506f6c696379313020737562737562\
        4341301e170d3130303130313038333030305a170d3330313233313038333030305a305c310b3009060355040613025553311f301d060355040a1316\
        54657374204365727469666963617465732032303131312c302a06035504031323726571756972654578706c69636974506f6c696379313020737562\
        737562737562434130820122300d06092a864886f70d01010105000382010f003082010a0282010100b60cef1c79d53a305ffc3f562709c1ca7b8ee6\
        03f043fd98d12454e98047a55e684893ff6a731e62fa362c4053ce2163e8fd5d5669c640e19dd621d3f9eecc36d426533d7d497daa3280095c6ae7a8\
        8b650f1f62e5be71c6a4e19f669aad23feb2d4a7ecefb45c6ec20c916f3344f5d8d833a145a6043b37fbb9e5e2345c7d4832e8971c993c426219e157\
        dfe5ab0d78d9547e709c2815eadde5fbcf19b0b43459181b8b582870e0713adad1e74264347a0e17050d96a3e26c9bc190b62b9483af2623e5a975e3\
        cb9960c4c0b27921fbf4027d43f51d31b25d0bc1cd997816c57b8afaf2279da389923990158f4c54cab7e6321d49a643ebd0f984e5ae04ed11020301\
        0001a37c307a301f0603551d2304183016801458504f0ef2fe7224a4d0773fa0962c77b524e821301d0603551d0e04160414968c71fc15a83bced9c4\
        f8c3d05f69717ce8004b300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101\
        ff040530030101ff300d06092a864886f70d01010b050003820101002974fca156fcfda60b38cbc8607fcd40119ac005751d33bd68e729f74302383d\
        e537fa02dde4a9c8135adeea88a7f9f0d2b54b806a70e42f62760fdd8792981122acc82d80943414647b474160a188720d8ded59a93de27b8cfadbae\
        716aad42ec81eb318e87c4ad73bb9892ca5bdad082c9043ea5cfd5d92ea0802d10b80134fb27ee2441a50b2a11f37012af76889a819c65d67ad5aa8a\
        edbcf4f834c318975bb5e05b489e9626c1facfc00543ec80be6117c108ac9ecb9f5980edc2eb24c31a0018bfa24d5623d60b6f794f4ee33ce1d3786a\
        393ea8c06763af25fa547f4b74916d43b6e7f2b4797eeb93f4eba2d44827c28280b43108a55406bc212d2ee5
        """,
        "ValidrequireExplicitPolicyTest1EE": """
        308203923082027aa003020102020101300d06092a864886f70d01010b0500305c310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312c302a06035504031323726571756972654578706c69636974506f6c696379313020737562737562\
        7375624341301e170d3130303130313038333030305a170d3330313233313038333030305a3069310b3009060355040613025553311f301d06035504\
        0a131654657374204365727469666963617465732032303131313930370603550403133056616c696420726571756972654578706c69636974506f6c\
        69637920454520436572746966696361746520546573743130820122300d06092a864886f70d01010105000382010f003082010a0282010100b08aab\
        2c3d65ad8fb5d3069d25960f40f43670284d2d7b8cf806b84b5842977b775254ac8790c5f30e52d292578c2621b1bcc9bbd8d6c60eadc01a077da9fc\
        69213cfecc867348f2037c925b136ccc2bd8ccbd343c691bfabefa1bfabb17d33da30658adfbbdb608c958cd911bff58bc31f9ca6bf3d9f71381e3f6\
        98bafc7ddaa467617218bbd3190173db2bba3f4f992743eb2ff8e9e8a3d702a31b010504f1bb803d50e5887c8f376815416ef8a31d0844b36725963a\
        a3861a9ab1a9f9199a745c89a0f19e4d7ac71c1a3b54197bf26e9b11e69d34104ff09ea5de162912f444baeebf71b2c086a29f083c1d843cc0fd0cc4\
        8513401aa88606545cbe8338a10203010001a3523050301f0603551d23041830168014968c71fc15a83bced9c4f8c3d05f69717ce8004b301d060355\
        1d0e041604148c0993f33c13ac66338c1d7e6674fa098ea7385d300e0603551d0f0101ff0404030204f0300d06092a864886f70d01010b0500038201\
        010047001851da11b3d27dd7dcfe5b0d648d98ca5fe11f7fe119f7f2d86d79277e98eba41afd0cc3f71771c1f5b2ab815d86c10ea9473e86db8515a7\
        71fc5589c7f5e8dbd55a3d2fc4401f8435e96794dfc3eb9f50246cf840a3a590351a871cfeec73e74de24f31455d214c084edaed0abcbc303e327549\
        81d6a59d57a0766bbabb87505ed98d717eec1a2fc5aab6c61959a8966ba8e8aecb0a317816093c22047b1be2acec3779859835212bbec213289d1095\
        e33868497f80e2d739510a959516de24df345edcf39e5f465edb99b81be978cfd548cb9c4b0776451af8afcd37c15b18206053bfd2a8cb23f2f2817a\
        bea97188939ee08c1bc5ff6295af2981fb87
        """,
        "requireExplicitPolicy5CACert": """
        308203a130820289a00302010202012b300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3052310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        31313122302006035504031319726571756972654578706c69636974506f6c6963793520434130820122300d06092a864886f70d0101010500038201\
        0f003082010a0282010100d7eb8621d07dbad49d06bddeb4cb79bd74712cce01ce34dee0f186051135c7f3c6a249c8fd1b6a74ee7ed67f07c0874333\
        8aecf48f47e26eae2f4a302019bc52f46dd6634fa8c49000228e307c80243fc0531bde00a94d6f16f1ad97e363a25f7bb40de0c5a6abcb2c70cf3188\
        b9c2d20a91f5a49c2b552baf87d171c5f0a2f05309d8fd447101d9a174d7b99402ce663fb8a3836c3376b83ce891b1b57888ad06e031d3ddfac312b3\
        cfa62377a21a56747de002518322fe403939425cb52396e55fdf472fdb2f06d35199481e359c4c8e72dfb9706420a9d2aab8fdc899ca8ac411d1c8bb\
        6710ed6c9dc51177ee0e8f6f7a17667af0f20261bfa9627adcc9050203010001a3818e30818b301f0603551d23041830168014e47d5fd15c9586082c\
        05aebe75b665a7d95da866301d0603551d0e04160414bb9183abaeaede5cd8e0f2903c5cfa9f2ee13968300e0603551d0f0101ff0404030201063017\
        0603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300f0603551d240101ff04053003800105300d06\
        092a864886f70d01010b0500038201010078960cf788dd34010d1754bfc4aed8bbc6cec436cfe6cf28b0dc62c980b557a665488097b585548536e114\
        415e56a537d39fea712d6db2763923fe691b832a151a900c6651981a03765b3136bdc0c12553a56b264af79db8e64f6965985d461ada66d68e4b5dbe\
        4f793e2550b1a86aca80b6d5c25ecd8ecfd6917bf4d40a56d33ccd8b7d6c827c4704d1f88bfb81d0e6267f8ecfc2e500bf70c941b55985eb4281b679\
        c59d1c482aa1e882a3bc0270fff037febd3592eaeb61574f69745ee8502565d67e816796a1f992d642fbef44ef781137e2f2b2148e82233da70bc81b\
        1268ac3667a5349cfbeff4e6bf7dcaf2027141bc27fb486d39da8808421f333ee9
        """,
        "requireExplicitPolicy5subCACert": """
        3082039e30820286a003020102020101300d06092a864886f70d01010b05003052310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313122302006035504031319726571756972654578706c69636974506f6c69637935204341301e170d31\
        30303130313038333030305a170d3330313233313038333030305a3055310b3009060355040613025553311f301d060355040a131654657374204365\
        727469666963617465732032303131312530230603550403131c726571756972654578706c69636974506f6c6963793520737562434130820122300d\
        06092a864886f70d01010105000382010f003082010a0282010100d3244588fc5c0dae157231083233f1c7645a6169f61c3397a86c57e8be7ea43f0f\
        2da5c62c4c6169377058dcbeff20da5141e28f8a5d165fd242c9b0b6912f7c10f5bd78acd8c648b081b2e03598aa78bc27a1f633ba1fa1a7cac92e09\
        e7190187f67d7811fce419a53df24149556b478ce394343507be2d413556bf39dfa5a650a26cabe19e29cc84e42c036f106bee9c85dc92e21eae4c63\
        b23c745f35ede16ee1e5a22d6fd3b0dd6e700e1dea4705a03e003d26451047e17964065aa9e6444867bbdab4cf8abef8f083aa44a6a864f3e1dc8a47\
        2192db87785d0249e818d520dfdb35133006e8247a4b8ace158a892019a99eb791d00226ed79b388ec2eed0203010001a37c307a301f0603551d2304\
        1830168014bb9183abaeaede5cd8e0f2903c5cfa9f2ee13968301d0603551d0e0416041437d3bfdedc50c7afc88ae892b0c44861f03a0401300e0603\
        551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d06092a86\
        4886f70d01010b05000382010100c616a78c8b4a8d7a41c28fdd309cd520564c379301b2b9f8006ea57856f16cc1d2fc530459f85003df67781efa9c\
        518beb8cde537a82f7cd6f29edccefab66c1f200d5831c464f8d6ff8e5ddd2e4fe4f7e2402bb096e2d67c40f06899f67c54f972d6369deea79c1907d\
        d85d88f49d56ea9b12c5d3c7e1a04dad6fe68297248629b3e60580387217894da907d47b26c9d1274571700b425d15aa787aa0729783979700d0898e\
        56ea6f2ce885e28ec927ff8a7c094c0f5d56be9f1d71e6e24bed7e987f5ea1dedd68837f7c1dfdb4c8be69310b20b52f37cae63b3d423a337e972569\
        6426e6482a3cc2770d713d0134476075d3249c4459f5245a8e59a76f24ef
        """,
        "requireExplicitPolicy5subsubCACert": """
        308203a43082028ca003020102020101300d06092a864886f70d01010b05003055310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312530230603550403131c726571756972654578706c69636974506f6c69637935207375624341301e\
        170d3130303130313038333030305a170d3330313233313038333030305a3058310b3009060355040613025553311f301d060355040a131654657374\
        204365727469666963617465732032303131312830260603550403131f726571756972654578706c69636974506f6c69637935207375627375624341\
        30820122300d06092a864886f70d01010105000382010f003082010a0282010100e68b23d293ec41ded5b4f1f6af7c64cbe7020ab669542a56bfbf62\
        547b182fe16f351a09728029e18467e535712f4b5c690f46554106fa687c24fcabdb6d833c69cf88f293358caeaeb228ba1ef40750bab82750e6d610\
        884f474bb584beef663ed8b8a9559c22eae17ca1ecbd802eab363ee1436b9e8f50cfd923af8b58afe457c4771bcb64cb5e5bc42b3806efd5e6b6f0d6\
        ef4b5f8908644011074b0d388fe76752584f441b7262b5e80240c44ca60af8222ca3cff43f20e564daaef1f2626fa3f55159429ec439e7aafb718e0b\
        6e35384f8f4bdfa636e306faff980a14143186fb7d82c194b4d33a2143ed4a1f0c6e24578075e66457ffd6788c8955d6550203010001a37c307a301f\
        0603551d2304183016801437d3bfdedc50c7afc88ae892b0c44861f03a0401301d0603551d0e04160414f8822f79ffb47e0802db5baf329de43561b5\
        6c1b300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff\
        300d06092a864886f70d01010b0500038201010037b6814cb852eb63fbb1bf6b537f6aad982a792493df3dd6580e6195304625449a97e08512ab851a\
        fd8c434c6bdd3fbe1e74e126c608b87030d8e98d65d2580f4f9a99e09fee5e1b9502e965dd43e76587be4c815ff9510064aa02dc939ff00f3e80513e\
        ff416ca3b78bbc8ec2dd894bf012108d691f57295f5dc7fac13935dfa5e532ff6d2addb796b56aaacdd61c1bbb8c11d8c3afa1505f22bfed4345b2c3\
        df3566aebdcc25bdbe0a6df60c5bf1ba3b7abc056ea34c0f6d8515def1744081818066d4981e229c08261d84a2526633be483b83c305da902d864db4\
        78af65bcb3e8ecf4b8ebc976920b82a320a6ab24ae7284ae97aacd43faa20e13aef6e71f
        """,
        "requireExplicitPolicy5subsubsubCACert": """
        308203aa30820292a003020102020101300d06092a864886f70d01010b05003058310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312830260603550403131f726571756972654578706c69636974506f6c696379352073756273756243\
        41301e170d3130303130313038333030305a170d3330313233313038333030305a305b310b3009060355040613025553311f301d060355040a131654\
        657374204365727469666963617465732032303131312b302906035504031322726571756972654578706c69636974506f6c69637935207375627375\
        62737562434130820122300d06092a864886f70d01010105000382010f003082010a02820101009537f57b0409661221e0f989f950f74f0702b767b8\
        98fa521f89f758c14884b3e4e1c2d0afaee5e138f3642860e68935ae16fc46b3978dfe8b6cbdb530cc7d9e9a64d9615fcac59e602cf4aafb981f4500\
        522db1cdeef5eabc0d0e8b6f9dd0d257d6f290a8c63b0b383d30efc0134a74870fc2a1713dd6eab4639254dc4e330bd0d0722321e90bc62cc3e78f68\
        6674f4497ed85fb69e6a009b0c943653c30f6d496d2d2772bbf79f85fb59704f4fc211bdb9bbeed55a3c27d9099333750715d6ec46bd38bbd897d09e\
        d79ef33183d381eb57dc7054532aca9a1a329923a849eabdad105968e45b3b65e169ff2dc4e93ac90b816ad34c7dd36f47dba647c07e330203010001\
        a37c307a301f0603551d23041830168014f8822f79ffb47e0802db5baf329de43561b56c1b301d0603551d0e04160414fa62babd7e5e5fdf1fba07be\
        1f793782dcfc1328300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff04\
        0530030101ff300d06092a864886f70d01010b050003820101008fc2747c11180a79919854101d552037bbc2d36b10754d318114da1333623314c239\
        c719869174819d050f2e218d00e498ba2cf84eacd2658910bce610542a300a5a6538a7e2ee365f201b14f8424e697eaea1f72cac199d637864037328\
        8659164f0258e89f4ee0e96842a04ac1d1434c69db78293e79cf0d569051d877bd367f7b5d3dd7ae60ef4495181f8162e66336ec7208a38df835c8e6\
        dbb2a4132f2de0ab3e49748c1c13ad4b80602a2bdd81204c4d625b62ff2f1db5819d084519bcfa583f727a79b9868e1e8d915c2181aaf5f26e814ee3\
        d4d368d4207b2887c2656fc45e88359ff94b7438338898f7b18c7a976cd1f7932dcdc75144a967c84de3
        """,
        "ValidrequireExplicitPolicyTest2EE": """
        3082039130820279a003020102020101300d06092a864886f70d01010b0500305b310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312b302906035504031322726571756972654578706c69636974506f6c696379352073756273756273\
        75624341301e170d3130303130313038333030305a170d3330313233313038333030305a3069310b3009060355040613025553311f301d060355040a\
        131654657374204365727469666963617465732032303131313930370603550403133056616c696420726571756972654578706c69636974506f6c69\
        637920454520436572746966696361746520546573743230820122300d06092a864886f70d01010105000382010f003082010a0282010100ce706e1a\
        c3e5a10142e7a8700d10581f3a46e940a528756f50698e1f35a668cd8fd0077a8639ad7e5ba32fdcaa15deb126ccbee7fdb88fe91a63858e8c328a83\
        ed2deccf4b1b031a9e41e798eff9b449c2a586da224dcc7202bac6a6c39ae1c955b3c17bffccbe8fe1f71e26b0290ea7c18ce1df820d714cad94b77e\
        1ba9084f6cbd27b07cddad291efc4655702554551e50867535fef99ff2f4204cfdd630461ecaefbcdf3da46ccb50f582c61f78114790e2e21ac0ee00\
        24c886a335a956b179614de3ced1bbee890d5719f100f451b3c28b3a15113a49a9b40005d74a01478270de440d345daa797c2d08abf89da15a8e357d\
        c85a0f37fc194ca0c0fdd86f0203010001a3523050301f0603551d23041830168014fa62babd7e5e5fdf1fba07be1f793782dcfc1328301d0603551d\
        0e04160414d3fc6df45c144b71d966e8b5e33a6227e8c42e7b300e0603551d0f0101ff0404030204f0300d06092a864886f70d01010b050003820101\
        0029f1585d1966c94d58116dbcf1b0edce148b761046ec4493ce723a44cb3bd1efca682c92f9107b36131909184e1cc4fbc4fe5685be5dc18ab6acc1\
        6961de56efd2e8aabbcdcecc6de1ea0b4bedc9cdd588c15793b5a4de0bdee8d071c21f76ac84ddb49149dfe20096625e4478116a7ea632e8ea2c4645\
        9ecedfb3f9083a21dd841d16f90ff7dd7d402a27ae9713a5862947f3233a743067e49682c557246ea4cc31b796cc9534d33233e2848dc775af610ab2\
        aab3d5cc2a558ea5456097c532cd45c413cdb8f0e8bdbfb2d98f1ac1e9316002e71725df4e8576a3050598ad81150eb60621bd7e086fb175988c249d\
        71276468804d4f16c22134d92857db5e1e
        """,
        "requireExplicitPolicy4CACert": """
        308203a130820289a00302010202012c300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3052310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        31313122302006035504031319726571756972654578706c69636974506f6c6963793420434130820122300d06092a864886f70d0101010500038201\
        0f003082010a0282010100daf8255d27143f07234147a665b08337fc4b1995a4b6882400d92c483fac344dcfafffe52005c0c16e54ae7c448511f6e1\
        9aacd6213c54c789a8babbe5f274d64af7140576484e0ffef51294354015bf3084118e8b624d5b0862273b015ed50440eaaf5b19fb9f37a9b06efc00\
        60c2f523a0a9f4497fce93563b91775d3688a49ea15b25e8fc5674f4c2cc1e1ac064a8b97622276c7ea99bc3d83ed6c0c40d46aa3166150929fe2749\
        d75b33d322f73b06eddcd442530bd85ddc069e9064b97b83504c7a226193eba008f604a056a5e6d7e85cefcb0496b94547b25335a69eba5100708ace\
        5da8a35112af73de6c9f0bce23a15c9b7acc3eafbe84107f3fcbaf0203010001a3818e30818b301f0603551d23041830168014e47d5fd15c9586082c\
        05aebe75b665a7d95da866301d0603551d0e04160414cdd1dcccd43163072c5d36b10f8d9e75be4b5e63300e0603551d0f0101ff0404030201063017\
        0603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300f0603551d240101ff04053003800104300d06\
        092a864886f70d01010b0500038201010019757edfd1dff83554788c5d5ab25a9e0664f838b895f0634b663868fe6066847a8ff7b2d4d9a44c68082c\
        c706dd3327df258e721067bfc7e2c4383ffe8f565fe453aac0a5cedc07ac42a72b3957fde2803173daa43276d4e53dd84bc0c549bbd4a9c3e7702434\
        f5499d2fe91c160e2de365988a07b93326c47faac8f1b61a42e0a7dd1fc18fd4322adbc850e298809652dda2049f09d4e3a23a162e9ce3caf42ac16c\
        c29ab55cbb3683daa7198010d104f2ddb651a091c65045a6ab722550ae058e04df31686270ac9f9bd1c77399a53354c22cb027772ce123b352392e12\
        7d119489282b1b2770902f6ce0c36888d22682b218a296729e47ac580e73f073f2
        """,
        "requireExplicitPolicy4subCACert": """
        3082039e30820286a003020102020101300d06092a864886f70d01010b05003052310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313122302006035504031319726571756972654578706c69636974506f6c69637934204341301e170d31\
        30303130313038333030305a170d3330313233313038333030305a3055310b3009060355040613025553311f301d060355040a131654657374204365\
        727469666963617465732032303131312530230603550403131c726571756972654578706c69636974506f6c6963793420737562434130820122300d\
        06092a864886f70d01010105000382010f003082010a0282010100b23c409951892bf4dfd4a5dc85c0457ce1af4cd6823c8ad1b4fa0cb9d4d055a595\
        50b6d590395094db3b5341c8841e688f26ef53078a6299aa304c523157a2e3f289c2260e92fb4b2e528bdf92c5d3e960bf7dea6e6961844ec60e0e97\
        19cd5e75cbbe2df9e7e77176fdba657524b0bf4e34ae81fbf3634de71aa4f213f68b20a1b1bf5e285268957a35a2997f27bd76df1714120390d43103\
        4ded442911a973082e324f70396cf95f77e467b7ddd1671caa36b15ff7ba9a43614e79e31e297b37fdf71523a93bc81678b05dcb785b89d3d6b81563\
        67acd0dd1e0cdf4f15f26cb93e93e38642ee3e853a85182a3d711065ae426535d60a712f00662626c5787b0203010001a37c307a301f0603551d2304\
        1830168014cdd1dcccd43163072c5d36b10f8d9e75be4b5e63301d0603551d0e041604147def0e9417bbf6a797e6d822484348acb3eeba8d300e0603\
        551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d06092a86\
        4886f70d01010b0500038201010068d45e55a2d17ecc1464de52122c1f93c036c790e9d37993f5080356b13864fe5e6cc78f05f1c761a78a2acb329c\
        68ffd28c3b7c6b8e9c96777e8c737e5a96900a8991c05359163cad6f81d17225364200bd89ce3e2ffc4c1bde69390936640773a5aed217935ff1a474\
        ed387767a81f4ab32c377291bab453316a338cb6865e23abaca10a01155ffc06f2b672864958c1d3a7bde62e24e3f81ef6518a18f1f555a8dba7267d\
        eae8f3564dc007f84063aabdde794e8923404d66b51d5ea68f6f40eaea63edfe44f9255df3a32cf53453eb706bfdaeb9f796af2be02dd93e7b15a8ae\
        487a0f0be84c7eaf2190b7d06b78ad42f46e591cc83ad49ee9e8bbbd8ed0
        """,
        "requireExplicitPolicy4subsubCACert": """
        308203a43082028ca003020102020101300d06092a864886f70d01010b05003055310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312530230603550403131c726571756972654578706c69636974506f6c69637934207375624341301e\
        170d3130303130313038333030305a170d3330313233313038333030305a3058310b3009060355040613025553311f301d060355040a131654657374\
        204365727469666963617465732032303131312830260603550403131f726571756972654578706c69636974506f6c69637934207375627375624341\
        30820122300d06092a864886f70d01010105000382010f003082010a0282010100ca6f657c944f5c7723cef279627dcb589401cdd2f79117a85667f3\
        d1f524f763e0c94b67611c90661380e0cdf2776fe0ba2e1948dfce76686b082988cf113b96a8f1664f7049985dacd082d5d251b99f1bfe7bb832eff3\
        294ca3e0eb5bbec0769311cb8030d5bc3eb5d3eaea82945720d9513f4deaa4296009192eef6c05fdcbb1318aad5bc12fe4a241e5257a3d308c7b7216\
        9076f41fd2dcdd4c7f7d58061d6f75a3a6d4acb6eba8b9040ab973d25da967b0ceb99815400d98468bdf91a8ea987251cc9a436b676a82d5e622e80b\
        94c77278b1be4efda679f1b19c2a2d822268149460d2b728a12b7cb166033afc9a153658fc4221e106d3fb98b76e0efc270203010001a37c307a301f\
        0603551d230418301680147def0e9417bbf6a797e6d822484348acb3eeba8d301d0603551d0e04160414a9eae6d39eb00997afe7fe1e2e1032a11067\
        4c86300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff\
        300d06092a864886f70d01010b05000382010100aa96bfed65a798f837ddaff2601c5835f1f5c4968604a06a88f306e1e547edd3408c88b1c8cd01a5\
        b1f0ca1eea766574930bd2086c41c8c3b655773b64bc712eb8f0529f2f4642fe0a681d1a7658b255a6b7abca189aa049960068362f49cf6dfaa2daa6\
        7ee22e07f863a2034e9c924cce7f8761880674858a8898f8a49f0249eb1bff2c75ed57fb5e09f23f131e0fd2197a83df7469ffeed04ce0ca7c4e09c4\
        16568eba3c9d6048f4e3e1233bdc10e63a26a53f99e319495f9fe6159d6a864c4dcc6da2e3e69a456d77456e766cece7dbd998541434600f0a22c58f\
        64aa9b4c50c6f6312674764d6acffd21724fedb39cc2e19496346af27f4efccd75a683f1
        """,
        "requireExplicitPolicy4subsubsubCACert": """
        308203aa30820292a003020102020101300d06092a864886f70d01010b05003058310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312830260603550403131f726571756972654578706c69636974506f6c696379342073756273756243\
        41301e170d3130303130313038333030305a170d3330313233313038333030305a305b310b3009060355040613025553311f301d060355040a131654\
        657374204365727469666963617465732032303131312b302906035504031322726571756972654578706c69636974506f6c69637934207375627375\
        62737562434130820122300d06092a864886f70d01010105000382010f003082010a0282010100d905d3c4bfa8c042aa3c4dd760b78d2cfea06e37fe\
        ef8d46ba8088f606f7f648f452990ba578b596b27b82ea448545fb13d7a8ec708227ca31c6ec406bf4a0b14dc330bcb8a44a351f83eeba122d3f2a81\
        cc9c668f6babade0a3326535588dc78808c8216d70ae3d7d3e8e747635f3e9f30584e661a21a60e443cae973fc2aa8c490a412f9b717338f73fcbb53\
        41a6df6533988b0b599fb7dc7548f21ad2d208cfa39d8a9180544b8e50c9c394a754373a5f7d8376c90de7754f643c04644659fb8f2016bee46e3d80\
        4d9f59df630606dda22c4582b31b99e5c9ed74594409a0ad8148b289ba791698c9bfe5b25ecb9d26b0cc3f979fd1db8fb4b9f6b15c346b0203010001\
        a37c307a301f0603551d23041830168014a9eae6d39eb00997afe7fe1e2e1032a110674c86301d0603551d0e0416041414bbd126f49e813c8b0e12cf\
        d97b15b22cdca321300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff04\
        0530030101ff300d06092a864886f70d01010b05000382010100784d1ccfa3fe075bcc5a7265aab0a63586c6b4c88f7da7d06830709da265c633509f\
        ea553ec015a945bc12d9595dae4e82a87a52510d22c35abff9607875cdeaa532f8e87cf18696a167ab77e1f594141ea0d387cbda869173c30d8f4f9d\
        606f455e8dd7f558813c900fd40f68d976eebc118016320820be93531a7aeb07cabf77370f117a21385a381d178bf787346c0a9f2600bdda09bf1dfc\
        d98c0e24ffb4bc00f3af56b691c08976a8797e661bc8a5166b9ed2446254d9e0261dca196c5e1deb2a4cb93e89ff0cc3c89fb46c1e8002e8287df23f\
        6ec4dc05b4302da60c5db3f30e17745e5eea2dcc00f1a55cacada806669ca4b8634e1122ccd466ef2d2c
        """,
        "InvalidrequireExplicitPolicyTest3EE": """
        308203933082027ba003020102020101300d06092a864886f70d01010b0500305b310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312b302906035504031322726571756972654578706c69636974506f6c696379342073756273756273\
        75624341301e170d3130303130313038333030305a170d3330313233313038333030305a306b310b3009060355040613025553311f301d060355040a\
        131654657374204365727469666963617465732032303131313b303906035504031332496e76616c696420726571756972654578706c69636974506f\
        6c69637920454520436572746966696361746520546573743330820122300d06092a864886f70d01010105000382010f003082010a0282010100d1e9\
        47f6212cfb7f2e4854fe1c42159037520daf76aa1cf7f3c209070e1e1dd921950f3f4dd3934db79dadb591143f84d0452589bcf67b5e2876ff7f7441\
        058b10b40d6d1dad017d35aa7ac1596af3591783d5c0ba4cc53909731afcb174bac57f92548b041a45e0645ef3128fd227c364de79cfdbdb90c9c90e\
        2e5a85f5cd7a0fde498e5570ed602efb507e99525322cced0e48f9b0f633c58bef2cb911984de7a09829a19ec7a8c601fe67e871fa87ef43ecad7621\
        95d42d9028e2b2d41b177b9e9bc3845b697557e7166adf79e1550efd8cd3d5cdf2a810f6b6c276f1b30e69d6e451842c44311061f5d3a429b10096b9\
        185b4ad269ff3779390828d9dbf50203010001a3523050301f0603551d2304183016801414bbd126f49e813c8b0e12cfd97b15b22cdca321301d0603\
        551d0e04160414b2084a056168a990af1f70f9b02ffee29a01727e300e0603551d0f0101ff0404030204f0300d06092a864886f70d01010b05000382\
        010100573dfabcfbff51ccb6d5aeac6e45f8f6a6947ea81ed20d4add860e311432dd619f6659d791b73cd9292f81339dccc0442069b118bac2eef91b\
        d76dd1bfe9dceaed86d1b9e29d89acd6eeea70b6867df8dbb70110c674f5eb4594bdf4459109c8c75da68241a6452fc918a7022b34332e288ec11c31\
        8c42758497bc672acb94d6b405da86d62f54ac1cc6cc8945f30d52fce6c70611f6f305736fa81ba351cc4fe234f698aa3ce8c3b1917c66bcec6b77e7\
        fae19f1996ab34778aee82652a8243616386e7bf5cc4d5c56032852775208507177195a274622015fc1a5b6ff216deb2e5aefa9dbd3fd65dc21741bf\
        c64b912362113a9b5f76c87ca396693bf64992
        """,
        "requireExplicitPolicy0CACert": """
        308203a130820289a00302010202012d300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3052310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        31313122302006035504031319726571756972654578706c69636974506f6c6963793020434130820122300d06092a864886f70d0101010500038201\
        0f003082010a0282010100bd1fbb6fb2c75cff076eab1d7a4fe5bcdaa316251175f7453c3a3a7c62d3b5d43f9d5eea2c6305b5b3683a1c2f46ba8302\
        5644bb1f754ec780f44fea18fc676ddaf54a58500b3d794f91762f71eb6b65e06e71cfbca101dd81478c2a91706a06b3a0e7816516c42aecf7d9a98c\
        41a8eda3a46c74e2a7f06fed09fbcf5928aef9ef56a6bd4017cfc5e3d9b1291ac7a3ff2c2e71d9101600e0d215cbf2ae5d387391899f5359df55e8d8\
        8cd3c30bcad5ebb32d0ef2574382a46c04a7957f73cda42e25b4fc01e51e0cc9d829bb2cf557164eeba4224e393cc009bc5f6d9cadef9733d9728235\
        c0bf17ce777b5e9c060c28edf6c8dc7c51be3fd8279e97bea07dd10203010001a3818e30818b301f0603551d23041830168014e47d5fd15c9586082c\
        05aebe75b665a7d95da866301d0603551d0e04160414b9ecdfba5222b8b8be6af7a212d52720d6670435300e0603551d0f0101ff0404030201063017\
        0603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300f0603551d240101ff04053003800100300d06\
        092a864886f70d01010b0500038201010056e56d22b7fc7da62a9fe0e9ed926bf8eefee4021783677cd54dabee692c934775fccd98ead8c459fc63f5\
        ba40086d89ad540f01bad3dfaf3f7cccaf89be05a18a3ae8d25ba5628075c1e470115082b24470d69b860b02dc3b91c77acaad49fdb9a296a43fef28\
        adf749e68cf730d8086d5d9e2eb57c501a08c2a52587d9c9babd5d2d863411559a2ed974bc6dd90b3a0951da107e275c06e910d6fb3de1f49ea3ce8f\
        51299cde5cbd47b7bd6ea9a5631dd6f3e5165a73738f8e5cee4868ecec52a326617083f7d01aeae7aeeebe159fb691d34e135d82c5cb10c674b00b58\
        cf74514f0251f76e9f8a3e78b17ae9a45269f0e4d3155f6efbe93fbb7aa619026a
        """,
        "requireExplicitPolicy0subCACert": """
        3082039e30820286a003020102020101300d06092a864886f70d01010b05003052310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313122302006035504031319726571756972654578706c69636974506f6c69637930204341301e170d31\
        30303130313038333030305a170d3330313233313038333030305a3055310b3009060355040613025553311f301d060355040a131654657374204365\
        727469666963617465732032303131312530230603550403131c726571756972654578706c69636974506f6c6963793020737562434130820122300d\
        06092a864886f70d01010105000382010f003082010a0282010100d6426be94d3dcfeafc691fb546f848028f83d00176768ee008cc808734f7cfe2d1\
        1c0747a9e3b0a6c51a4c171111557632c0a858093682c1ba9a45f3ae929659ba0533ed315761e65a30d26f8e07358130727490f2e5b678867f076654\
        11d9e438306f213a0f11bbdfb9b71c081cfecdead1b9284dc81fe6ea6fc7831eb9fd998b2e58daeb639d3fcfd3c64faaf8db9d9e482458815aa2a17a\
        3f13f26437f9ad2eb01726e2076137c444d585148056e2aa257893225fb142773af3f1da174d0e8fa525dafdd79b2f292dd03ecfe04c04b120b28f3c\
        e024020b0f432961317963864ce19cb17185d82731a3e1e32290edbb2f8d8b2281ac2c928c959331e6d4030203010001a37c307a301f0603551d2304\
        1830168014b9ecdfba5222b8b8be6af7a212d52720d6670435301d0603551d0e04160414be6278fd3bbd6e9c0b33f23b32aa4108f3e5895a300e0603\
        551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d06092a86\
        4886f70d01010b05000382010100b5498efc22f971c1fba7e9ee11bba65f65bab8d49767f560cc48ed81a5ea6e6f1697483986bf4946baf4c328024a\
        a8d2d467919f1893fa8a74f1ea23b148fb27f78bd54f7627950341de6d815bcd0c00be06d58fb620689df83ce20018e5bae8a128a7bd8126eee5a961\
        dfd46896f08ffcfb949975f9dd226f9faadc3362269cff3417bde571c267a3ea27ff35fc4af2eaa06040ee350ee9750944df59c1e63b8e98d0989911\
        6c0ac81dff1751a1070f31679fd8e86f4b2215805f49bc84cc318eaa97ac031ff67a70f700719d09001f37a8faf1ba23b1e798fa8d91fea280c96e90\
        ded825a23df76e8f71ab892ea8dbea7cf997208753e9a3b8ce94eb8c9832
        """,
        "requireExplicitPolicy0subsubCACert": """
        308203a43082028ca003020102020101300d06092a864886f70d01010b05003055310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312530230603550403131c726571756972654578706c69636974506f6c69637930207375624341301e\
        170d3130303130313038333030305a170d3330313233313038333030305a3058310b3009060355040613025553311f301d060355040a131654657374\
        204365727469666963617465732032303131312830260603550403131f726571756972654578706c69636974506f6c69637930207375627375624341\
        30820122300d06092a864886f70d01010105000382010f003082010a0282010100bb62684c3c8a80f611170ed6235c74a832f11703dd316aea0cd3ce\
        dc85e05afa31689b3d4d32740eed32538581a8d451eb06aa3de44bb578bde51560eb40861046d8e23f274d53468f45549c37c5fdecb566b20fa4b876\
        1d613450601f60f5f6eac67667e80de00f4a13b9110607f419fc3079b755449ab8c829dcbe632a01ebe59425289c0e39727dd6fb00bd9f93a7a38a28\
        0f83c9149f0a4402c89945dcc4716dbcbe0612c0841c75c5ac41a57b5f1a4220296f5685565d544a4e7d20b2ecfc8b8575fd49fe9ced6c0f47184b1a\
        c34cab94dd9f5cafd93d98720ff06ce56cbcb87f3989db824609916bf5c436a71c37b031569d4d784f0ec56deb8c443a550203010001a37c307a301f\
        0603551d23041830168014be6278fd3bbd6e9c0b33f23b32aa4108f3e5895a301d0603551d0e04160414ebd8977a7f7a233519e4cf97242722cc67a7\
        5649300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff\
        300d06092a864886f70d01010b05000382010100950a73f7e0eec32345f599a08c4d3efe849d5c2ced8bbc2e4c9502bcabf57f06328573a1bc55c0b2\
        48c44513082830872d7c5f6558ba8514694024f07553a4f5c3cd1e15bdc6081f6f2c82f1e6b019d1989bf7adcccc5641fe1c61a679b00102dcd3cce6\
        8ed1d040a3624ce58a0ab8817cfbc03066dd58d7a3febc270d28fd62904111813d678015105512e834c10a3e101cfe127a3d32dd5fcc268b75175f14\
        ed0dd408689caeb4e742bb4ff60fabd9d7d1aee68d7a8c5c4fa626844bc1add0b0a00941169059af41c0238fa24cc07842dd34ed373d586ff31f771d\
        90a1f962ca91188af7ed1baa0c6fe6de68ea1bedd6911ba3d44c58d0b624c7188c742551
        """,
        "requireExplicitPolicy0subsubsubCACert": """
        308203aa30820292a003020102020101300d06092a864886f70d01010b05003058310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312830260603550403131f726571756972654578706c69636974506f6c696379302073756273756243\
        41301e170d3130303130313038333030305a170d3330313233313038333030305a305b310b3009060355040613025553311f301d060355040a131654\
        657374204365727469666963617465732032303131312b302906035504031322726571756972654578706c69636974506f6c69637930207375627375\
        62737562434130820122300d06092a864886f70d01010105000382010f003082010a0282010100e1df14bcddd0981b41290252142945d77e16aeff8d\
        b0f6d2f1db17c5e5883ca8b30fef320cfe77470770afc93babe4367f78d97575a8be9fd94482cbfb0a07f5245b48d469c833ed6ebba497784f6943bd\
        502b69782a8f1136f9ff37c9bb0f0922a486f406fe6ada9af7b6c6ed7cc14d386c48d91f7241e80c073c8b45351e780fb8bc7d7a59dd82598ab657e0\
        286a936a05cb69625ba3458ca614fc04e06b981a21848afb2beb74f0cc82ef6bc22d95c3e1d4e457ff9f16e84774a38fed71cd7a32ce772f1055b0bb\
        92e4933ee0a323b6b9123b69495c295efa5aa281dd14878e0a23e3260e3104fd4d349baa286f4191cf8ff9d323773fa2247e326d716c230203010001\
        a37c307a301f0603551d23041830168014ebd8977a7f7a233519e4cf97242722cc67a75649301d0603551d0e04160414b5db04d6c820082f5a41c778\
        a34489dace2e6bba300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff04\
        0530030101ff300d06092a864886f70d01010b050003820101003b4574e1e49386ba6a6a3d79c9c494c9d13f7dfa61a47b812d0a4cb399bd4abf2283\
        808774530ad48c4365197db426ab7bfcf8417184b8c60c7592941c45ffd627ca7341b487ed20fb105c72489e1de336a366ef484e3242116c3caa5591\
        3fd95b4391ee72cf97f96d641529563371a0577a9ccac0e7365701a097e9342eb07a11726922010d8f92813e756c3669fc035d2944888d7d47515eae\
        47308f41960a90d003e214b75fa6acdfb029e567ab3fc2dfad92a412d6c5141e5348989fdf52d3b316f9b1873602d0633812af7a6046cdd9ad8ceb3a\
        30d457bd1762ff0c0adf027963fcbab6e6b1949b6552782fc7b1cb4319593afc9242babce2e299dc5ec2
        """,
        "ValidrequireExplicitPolicyTest4EE": """
        308203aa30820292a003020102020101300d06092a864886f70d01010b0500305b310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312b302906035504031322726571756972654578706c69636974506f6c696379302073756273756273\
        75624341301e170d3130303130313038333030305a170d3330313233313038333030305a3069310b3009060355040613025553311f301d060355040a\
        131654657374204365727469666963617465732032303131313930370603550403133056616c696420726571756972654578706c69636974506f6c69\
        637920454520436572746966696361746520546573743430820122300d06092a864886f70d01010105000382010f003082010a0282010100de0f15dc\
        432c3cb99ce3f6c50e43fd2c65110b4f77b1246b5e4ec80c1a66b3a9a03bcfa99da9cf9920dffac63d146fad5b8a235774e7c6006c1dfa5de6771f78\
        137de293ed73ca511626acabd8ebdcf8972347fcfa21b70d5afe853dd30fb034da260111bee3e6d9d3d85622a9443895e014d0e43b2b1a1b2d246b13\
        fcad38522201e9a85928debf4e82fd393a7e4a3f98e03032c65f0c766416809a739a8e32783ae81b2038522ea74cc81570adaf3c3b62ee8df28d955e\
        ae402a7f9f507fa3d4b6c51797e7a9ac043a81f57ced9f3fdcad1dfe7ed09d883a29c008531027c2872e24ea7e4ea1555b6f86f40ad6f2a769b0b999\
        a94b63fe1f924ee523df49b10203010001a36b3069301f0603551d23041830168014b5db04d6c820082f5a41c778a34489dace2e6bba301d0603551d\
        0e04160414d2289e892b806ff41dc89bc400c5c3a2abd30b0d300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801\
        650302013001300d06092a864886f70d01010b05000382010100930543aebf24b97bd79ebed50ab2308f2e97cffc369ffb8dca3311c8bcb51ba0ee01\
        f0a59dff6e390088a81a02b4bebd40a0bd1cbcecb262f2ae49b8bf8ff33d58ecc20a682bceb0379968bd207ab782ff17cd66a0ed55b1e1f55b41542b\
        aac7b200aa2e3190ea5a9feb97ef886e2b6d5e585c1e2e78a99d8b80ef60c9d03ba57375f4b3a950e8b498fd301437c3a0ea6234e1891e0e522eec10\
        585b44cdc5eba89b23b6836282da57798d52d27b7dbb90ed150564e45383ed2ed2288bb2f5056e0837a50f115853bcce18dab6dbd4b6c936bd749572\
        9b6e1a1acac953ef9754a95e14cdaab9266a749f74229412dc5310bb95c86b788b6a230d9075194ad9cb
        """,
        "requireExplicitPolicy7CACert": """
        308203a130820289a00302010202012e300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3052310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        31313122302006035504031319726571756972654578706c69636974506f6c6963793720434130820122300d06092a864886f70d0101010500038201\
        0f003082010a0282010100a954aa4717163083992ad1a113178a852180b5935df68b5b6718f245684f2ce2f82da1cad2c154bc819f88500700a1b7cd\
        8d3149a8b920f838abe4ef83ad499b77af8322bc341092ff3b9edb0bde234c8d350a5eb03b5b159d8f678b9c850d9190884f62301689437501ac6312\
        bb7a53e25815d05cc47adef4aa71364fc8ab01689dfbbf96f5c2bf45ab59285ec5fd08e07d83b582266cd12d1b16dfa3e232bb6503db61b9cb47dde1\
        6738b2d1d8b8aa7afd536bec7a4625bf035cb232fb1f54aab42a3a6f0c4bee35e7d064e9673d8ee4fbfb279c5eebd9d6fbdb942dc0a6620012509dae\
        7b1a967766f5e446ffeaa9e7a0f60fa232309b2b828c6ea15618f70203010001a3818e30818b301f0603551d23041830168014e47d5fd15c9586082c\
        05aebe75b665a7d95da866301d0603551d0e041604146c3197013520dedb35e50a6958598864cc21ce4a300e0603551d0f0101ff0404030201063017\
        0603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300f0603551d240101ff04053003800107300d06\
        092a864886f70d01010b050003820101007414298b935c55a93ec4088867f8f7c85d7437d763962912aa66eac10acf1f31af33abaec6541162d87128\
        f93c1768dd2edc6e6addeb0393edb4a27b6dedcc5a4f1e35e8b9ddd62fbaf9d68ade27886efb17db213f7facf1991c20278079513166f72ae12471e7\
        f094b234a3457b7ddf14759c50cd0cb917d134ae4eeed6b083a1e520baff85b3ef3b42ec15b6c967203308706a2f4c7d192ee9c85349b9bdd8e818d8\
        30b22f50d29b49a722c3fad82d612e575b95c83de60befb86b631e8827507c50e48bfc5a1c49667bbaa48907840da5170a3090e66d81865dd2328e60\
        ffc4950ecd65ff4d7651fb07b93e307f692a25c9a1f1ae4e4afb9cccb82c0aa166
        """,
        "requireExplicitPolicy7subCARE2Cert": """
        308203b43082029ca003020102020101300d06092a864886f70d01010b05003052310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313122302006035504031319726571756972654578706c69636974506f6c69637937204341301e170d31\
        30303130313038333030305a170d3330313233313038333030305a3058310b3009060355040613025553311f301d060355040a131654657374204365\
        727469666963617465732032303131312830260603550403131f726571756972654578706c69636974506f6c69637937207375624341524532308201\
        22300d06092a864886f70d01010105000382010f003082010a0282010100acd08287cedb64b3be61274c2ef7d71d247da67a3b45f380b0429a88fa36\
        89ebc16981d9508d5e5c13a2d745772a59be599ee4191297af76630b1049d1e01b51abfd86d5cf750a6b9231d2ebe3df7a1a54899be87bc24cd52684\
        224e9927a8596d643d7cbef1b02cbb336b7598f9c5b8dda2db74db1d120e9a4c420fd349803a9e8cd08df4ede5aa3afe9daf7bf08adfdd9ad22bd199\
        f4b9e8a5705c83bd037133204dcb821df3eebd1c9c88296f300154694bcc1fc3ce5456bac83ae20ff02b1d77dce052d315a2cc379ee56a1f1fb74b8d\
        f84735b6faa74a0ee60dc1cdf237728fc4eedec8e1db74070b2be52895239361702f399a0ef867f0a212f693d5070203010001a3818e30818b301f06\
        03551d230418301680146c3197013520dedb35e50a6958598864cc21ce4a301d0603551d0e04160414e75c258e7eaa4c77837bc3ea69d6c7a234e134\
        59300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff30\
        0f0603551d240101ff04053003800102300d06092a864886f70d01010b05000382010100a21049ebcb2b6ba28cb3cbbebb2c757bc1d15efe2bb0833d\
        bdce07f8e7ea1373b15414ffc57f50171dd0b4100aafac7404a459031430622e1b0998a54940dbb84fd617f7efdb59387d51784765bdbafa3ca4ac22\
        cd1af9fdc3c4abf37bb56b6fd5886295c0f5113fe4d91a04214b60b0eadeb3b890d432e83b5b77bbaf63822d14084ca646bcebfc93d6f672d290d62f\
        afe3379e815fb18c5e35bf3597631af3db4e759e1d8b135cb6c602810ec33fa2040dd0a953163d8848e76476065bce2322f18d43e012971f51dd636e\
        426f104e1c5b7640098432c63e1a189c913bcec657161bd01a1f0a5b13c2379174e3297a984006134f4e53d7efdea3aaccb96042
        """,
        "requireExplicitPolicy7subsubCARE2RE4Cert": """
        308203c0308202a8a003020102020101300d06092a864886f70d01010b05003058310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312830260603550403131f726571756972654578706c69636974506f6c696379372073756243415245\
        32301e170d3130303130313038333030305a170d3330313233313038333030305a305e310b3009060355040613025553311f301d060355040a131654\
        657374204365727469666963617465732032303131312e302c06035504031325726571756972654578706c69636974506f6c69637937207375627375\
        62434152453252453430820122300d06092a864886f70d01010105000382010f003082010a0282010100b0a2f3aae1b55b1a60edd389aeb3d7b2ec2b\
        a1625c27dab85dca1f172a3c3d606edd8b781f81fcac4b500130e739ca2b61df7721c271c9cbb1c99c1af8f40419938165802dc7289ca266db60647b\
        d30275363c6c6b5a0729eef014677a61d301d716c58cdab1c35ba6c88e33bc647c5a97c0d2c1148a5205fec642704ad54e4edf0cd8bf293dc12f2c83\
        990f2c1c5850ab12fd8bd140b472c7699e33c87d078171a0504a9b960c3ec2c59645054fe405b5d946802c62e7e198a34e1522856e47e0a871ee972f\
        5eaf2866c2e36d66bcc11d4d35f799c72779a80c8460a7faf7fe77bca8c395c0c26994ae33e02fdebd71e7af95a6e4e8dfb0ae5f2954712fef7b0203\
        010001a3818e30818b301f0603551d23041830168014e75c258e7eaa4c77837bc3ea69d6c7a234e13459301d0603551d0e041604146eff8d088b66fe\
        9ba57bfb643365ea0395489498300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d\
        130101ff040530030101ff300f0603551d240101ff04053003800104300d06092a864886f70d01010b050003820101000612f443fd4adff86c77a39d\
        e931a46ae998e3b058061f3a447b7102818a5de72ca2d60ed647495cb42c40e904a4ba7f8394e3d162f662a5f9b604b5afc7e471f00bd7e326eefaba\
        50405dd12ff02d99dd309fd78efce96a5fe8ea2ba3a8812459965aef485845c37e43f3906b384fb032809b8238f3169128ea2b095ab43c08c1c1189a\
        f0cb9c39ca329a68905bcff04164b77cc463d608770c444463fe932de89be69c87d4a61713b5bb740efa2bd4b35fb4e50ce15ddf1c9b721d54c53af3\
        d88f5ca9b8d07438c93046145bcb45742708935fddaf67da3ae5af2a43b0f8041129c895acf4d171bfc628a96736173e611c7728106ce83da48ccfce\
        86c39bae
        """,
        "requireExplicitPolicy7subsubsubCARE2RE4Cert": """
        308203b63082029ea003020102020101300d06092a864886f70d01010b0500305e310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312e302c06035504031325726571756972654578706c69636974506f6c696379372073756273756243\
        41524532524534301e170d3130303130313038333030305a170d3330313233313038333030305a3061310b3009060355040613025553311f301d0603\
        55040a1316546573742043657274696669636174657320323031313131302f06035504031328726571756972654578706c69636974506f6c69637937\
        20737562737562737562434152453252453430820122300d06092a864886f70d01010105000382010f003082010a0282010100bba85a90c82d94d080\
        fab0895802fcbc627d95ee3b58483eedf00ea4704c019bcb1988ae7d318bf73d3cd87ea55cc609665f6fb7fd381e084f11b15e59f17f4bc6a1cfa03b\
        929b9207f8b8b6b7f3932098aa2fb9603a330f0dfe2735520bd87bee9e7d7ae10ee0b571949c312de0c85e1da275b62632cea106aca4b5d46fe2a65b\
        aa0b40c9ab1cb216dc960b3be5825662d903a79f7f316a285ff01ff153539c2506ae00ad93b75a8107757868a5ca8d0da4ce970d0e9e61d92a409848\
        cf2bc6a394964809a422b5f47d1a32a1cc03de26e7f8e50de69543669973600fcf3cbe24ab404116df02f1175d49922cd5833e867852741f2645fb3f\
        625ff15a9230870203010001a37c307a301f0603551d230418301680146eff8d088b66fe9ba57bfb643365ea0395489498301d0603551d0e04160414\
        7b2c51613115adac2c6ba9be3b3b181a92aa7f44300e0603551d0f0101ff04040302010630170603551d200410300e300c060a608648016503020130\
        01300f0603551d130101ff040530030101ff300d06092a864886f70d01010b050003820101009c990c6f736df3b19e56b1a1ba8ad731566b110de285\
        5a391e4c04c2c2e69cece4c5722209dadb36b0c0e74f9caea50171367d3756105e8d1f9c680d919482a4577d6d403bbedf892f1b10fa7cb72301ff6d\
        7d46f38df1326443c07eb9528975432d53dad01170fe63b782308d3652ecf3f468161b196a53159df925a6b74691a1a5755baa0c31cf6e25f6c72d96\
        1385e858a4aa0ff3d70627e697f2bc2ad7f3e857b337c7c70c8cf4cdcec95e7bbc988dd3796152bdc2be9480557e69b7b1aad50c6551f37fd163e7af\
        da43cfd8fcca2f6bc9a41a8371128f0b14221a6330ec8683c3ca3f986cdaa4677e5becc880bd06fdcbed6c829aca87bb7f093d8873a6
        """,
        "InvalidrequireExplicitPolicyTest5EE": """
        3082039930820281a003020102020101300d06092a864886f70d01010b05003061310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313131302f06035504031328726571756972654578706c69636974506f6c696379372073756273756273\
        75624341524532524534301e170d3130303130313038333030305a170d3330313233313038333030305a306b310b3009060355040613025553311f30\
        1d060355040a131654657374204365727469666963617465732032303131313b303906035504031332496e76616c696420726571756972654578706c\
        69636974506f6c69637920454520436572746966696361746520546573743530820122300d06092a864886f70d01010105000382010f003082010a02\
        82010100e2a8837ded04c72f28b74212d012e0c7a17342d3c117dbb7f789e3da300365bf292cd3f5788aa19eedd6cecc3e1d0d7c090ebb660e96a8ed\
        e4139297341b439ee1fbfde505d31790d053dd8100b2b828003961180e8254e2313ee66cef3db1faec7c9bcc01e786573bc87b2457e3f98ac82a4328\
        4ef78f325b5ab71968c7beab4d42b62ec5ce64a6d864190a644aad214b9d51c779d0dfd64e4c60e6a136529f55e285e1758dfaf6c17fffb98c69d679\
        28306a0e61c2deaf7deb2f421113e085cfec65055a5fac2274fb65b08f923bbe0804cc0e5f6f5e22ba2e83b99b784ecb24541cd4a61a1b207e3e8dbd\
        cbd97e97a0bd99f58e1de30b28e0b30657b11b9f0203010001a3523050301f0603551d230418301680147b2c51613115adac2c6ba9be3b3b181a92aa\
        7f44301d0603551d0e04160414bcbb8f0c6e0d6dcfe8ad19c19090eaf824ab1204300e0603551d0f0101ff0404030204f0300d06092a864886f70d01\
        010b050003820101008cc25a0da49f64c6ef812dafa10680dbb928cb775ee035ff76523a6bf406d0ed871e2960a77835fc6e36b61cbdd1ec0bbcdb1e\
        9e461fd2d14cd05871de7e8ac0d4dfd6722dbb09f61f04c88b0f6343f111c0ba91ce69c2a2bd5f29ffa668d196a98834bc59a6af1568f3dee15ffd1b\
        f42153a52f923f54603289da5678e4478fec03bf5a278f7052974f91566b99738068cf2b311f2bc8da21a5163c5363b9f92f0c25944a4040f23055b4\
        917782f4eb6781bda1e0e444ae1d3d0c723fc6e18dd794a8f7451a74302900ca428b73e28d1348295701a607bcb00bd7c11fe2617f70b3c5cdb89564\
        106610609c0b294dedd4d000627be3cb762089bb01b9471f9e
        """,
        "requireExplicitPolicy2CACert": """
        308203a130820289a00302010202012f300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3052310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        31313122302006035504031319726571756972654578706c69636974506f6c6963793220434130820122300d06092a864886f70d0101010500038201\
        0f003082010a0282010100b3c5f8b9f38785f36b4e85690c6d5ff7395a46ad61f5733b8cc9aab4cf468f79180146b201108bd0a6afbb067f4db6d7f2\
        ad78ecc893ade3baedc95d32046904c81b7f52609e85a2ee11138b7a6301e2ecdc28b2d27e8fdd70777c3195783149fa1123d69f2d0f2400dbe1a912\
        6e1592e87e4b03d8faa9e31cdb5d677e0cb92c18c98aa34bea911dc857e25b9f548cbdc4d7cd3fa66e64b718946d0023aacdfdbebe53114adc9d7206\
        1300f5c0dca26bb1e8bdda0bd9dbd26fb09b3b0dba1afe4428b3ca7c14c118cefd2549cc146ee45972d402119ba2c088d1b2ec64ee28c7bab4872dcc\
        34c3a4c6fff8c8eaaee20e2583895d99fc63e71495e10a28152af30203010001a3818e30818b301f0603551d23041830168014e47d5fd15c9586082c\
        05aebe75b665a7d95da866301d0603551d0e0416041436a9d9fbaa382fa0f74c3bd9859d9a15a32da9c7300e0603551d0f0101ff0404030201063017\
        0603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300f0603551d240101ff04053003800102300d06\
        092a864886f70d01010b050003820101001ed0fd308b696e2645f23828542b8aee1b8e5c0fa2087a9f86c065d8b67b2ad9f0172167b573c5c2413ca2\
        d53ad004af8088cfc0444747d9955203e578e338263c85c88956b5b5e04f5dbbaf33b190cce6945390eff123028d1cc74e1b15e5b92f4f0e55dbd3e4\
        f2f6c814d3334857967e86adbf8441d1ae5a856d79deae02803394c89a0c39c446462f4bc434e85304c80a6cf878d70c034e27d14f78c27a9988d85c\
        2c475fc97f7966ca4e02cdc4d98181aff5a2d2c94df7ee980a975a618e94ccaf5acedd6ae2df69e0f4df6d80f18ba84f92c80c12815f52db248a4add\
        0f974f61c1b8d88cc24ce92c271d6ac62726db9989ed3b8d86d40a05e43715e5d3
        """,
        "requireExplicitPolicy2SelfIssuedCACert": """
        3082039b30820283a003020102020101300d06092a864886f70d01010b05003052310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313122302006035504031319726571756972654578706c69636974506f6c69637932204341301e170d31\
        30303130313038333030305a170d3330313233313038333030305a3052310b3009060355040613025553311f301d060355040a131654657374204365\
        7274696669636174657320323031313122302006035504031319726571756972654578706c69636974506f6c6963793220434130820122300d06092a\
        864886f70d01010105000382010f003082010a0282010100e41c908e23a3c44fa86678a56661bea9a80ea36f3d169f9747dada0b7af45af395fc3880\
        20eda6f8f324abbd665d74778dcfe020bf10a88cd2ef95b45d3a1c73254e9d8eae41294d6af14495f06687132760d0bf91c3ff7299dee2200110b337\
        72cb88454cf4ea71574ec4a44121daf6c7dcde38a7ef9741e4914717e5b35416d92dad2650cc1e549d20eae916628c84aab452304d7d8f0dd7f952a4\
        431a8e051e0112228b2d51d9d035b3a26466bc2fd839ae90c651c69573ba9b23c1095b7ac6aa7304db012e18ca6fd693b318118abf16ca8e3a146a62\
        38119f07c79b79f14442ec31fd8dd32d9114c9a02f77b30ef397edbafa7cc1e015508c342acf9ddb0203010001a37c307a301f0603551d2304183016\
        801436a9d9fbaa382fa0f74c3bd9859d9a15a32da9c7301d0603551d0e04160414efabdad8e18031a74316eec4760dafec6df260a1300e0603551d0f\
        0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d06092a864886f7\
        0d01010b050003820101000c1f680a566b4d931f5b2f476fb6410fb3ef3d740ccd5b7ea1acadcd4c82037ded498c0feee56da630739160920382f592\
        be2bdaf8db0f60336c2e217fa24517fc1f9dfb35180707910c6dadd50433406bb002b6ffcb4ede2939b65597c7baf47c50984ffc17aa5bc7ed678354\
        d8fd671b0bd345a10d1af8a1eda3f1256640caa95c42b13425ed2214cf15ded25f0bd0c7f71443513003ae0b1a58c6a36c479af9c14085c63b13862e\
        64cf780ca12f5c856320c33989f3869bdc929dfe4b02c55ddc447a8e0f74cdf5b5c23a82ebc9cf5a91ce7e0956a09ed0cc2c69e88a86915137b45a15\
        2092b3f1ddf86ca068ca1f51c4f7501e41ecdd72f275ac450bc91f
        """,
        "ValidSelfIssuedrequireExplicitPolicyTest6EE": """
        308203943082027ca003020102020102300d06092a864886f70d01010b05003052310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313122302006035504031319726571756972654578706c69636974506f6c69637932204341301e170d31\
        30303130313038333030305a170d3330313233313038333030305a3075310b3009060355040613025553311f301d060355040a131654657374204365\
        727469666963617465732032303131314530430603550403133c56616c69642053656c662d49737375656420726571756972654578706c6963697450\
        6f6c69637920454520436572746966696361746520546573743630820122300d06092a864886f70d01010105000382010f003082010a0282010100db\
        3625c19b462d4a4fc685dd0ff785395dc21cc6e528b6d134f1ecf2b72257a07acd184750aabf157444e0ca6161f26cd551e30991c89df26e16368582\
        4602c9fbbf434489cfc4bac9af488dfc0f8a144e099ad2ab72c853617945459da035d803b6443fcd2e596e4b2cba613f47863c4504547924eed95767\
        44c6806ff1decba516beff23726efd9b8cbb649d66ed0e67ca4424ceb7ab1e475233ef5ad9dee04335b132a3d866be78544a0a1dfb16081a47eaf3ed\
        0df6a120199cd309127199b756dcba20ba58ab1d5d09b4520b58f3d2053bc200aad0f2d5c1692c7eceee3b85d24888e253cb43eb1edf927fca89e71f\
        109f5af13d3c0af9c107c64f3d8fd70203010001a3523050301f0603551d23041830168014efabdad8e18031a74316eec4760dafec6df260a1301d06\
        03551d0e04160414bd827ffbbb700a8f1928ca5202942dc00028eb9c300e0603551d0f0101ff0404030204f0300d06092a864886f70d01010b050003\
        820101003dc754a01ac03ba0c207e00a357b0343e8da83ed64e50c88e1f4d06d3615cfd3d48a02de78b487376f260288acef885a84312d2ebe6cb43c\
        7e776ac2ea49664d8a0cab2bcb59a83956fda298a67d9cc34badfbd3daaf609b0be6884c3b45e4524d6204d68dbf9d577bed3e327e0744e36dfe1008\
        4f3945b7a5d15e4113885d4f7e8e09b774bf88dbe1326a8b7e210f21c92ab18ef0bf9f0464081cc5204406fe57d98f5159c54b633c39438bf46f7043\
        25950e772daeb557508a22d4f581d3062a06a992e8e552bdb1f5bc79a17d5f9b11e3960c30a456e8edbbe0db3802d7abc1d71f209ea52946c162157b\
        4d1dc60537b7a0ee201f4908d2d0167b765fee0e
        """,
        "requireExplicitPolicy2subCACert": """
        3082039e30820286a003020102020103300d06092a864886f70d01010b05003052310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313122302006035504031319726571756972654578706c69636974506f6c69637932204341301e170d31\
        30303130313038333030305a170d3330313233313038333030305a3055310b3009060355040613025553311f301d060355040a131654657374204365\
        727469666963617465732032303131312530230603550403131c726571756972654578706c69636974506f6c6963793220737562434130820122300d\
        06092a864886f70d01010105000382010f003082010a0282010100b22fac16dfe9540b072c1d2d7ce7d02402930dd56892bc51004f58921c36989ca6\
        a40866ff2101fd8a24abfa038a6f8a8d1949f4b4297a6d2a3a309333e0296780a5b2f7026a9aaf1c32a95369015e52f20053d1cf459a286525bcd521\
        78192240e24450cba55c5e15b6c345665a027397d328b38aeb65087673cc58f12c534fd3e96a74df24f898a178995edcc5c0510f060e85bef7c02c0f\
        f6c13fe43b21538b9a5f4beb66fecc2abe432e4abe4f1083ace1a2e2745da65c354cea20e3a38873b5ee1369ddfce7b3e2d81b138e2d00245fbdd673\
        a104e8c57ea6c34f5de74765232ed283ee54f14d4cdd3ef8b50f752cf1fd594437a9f47fd011955cc3805d0203010001a37c307a301f0603551d2304\
        1830168014efabdad8e18031a74316eec4760dafec6df260a1301d0603551d0e041604142077fe4c308de2b3511d8fb0f71c7f1d83980e47300e0603\
        551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d06092a86\
        4886f70d01010b05000382010100aa75af23a4144cd343d9c58a166d27b59cb6fada336a6750f66ffc0c10a801aae790855fc0b2a0aca922a81a92b2\
        f49d5961c51f447f78d6474c01ff7346afe3b6e102bdad1991b945ab7de6c776bee7fecf35eb0e53d620940b442f4949997b69cda3b7b4f3b8832383\
        494d9e59d8c181b9a7743ba0a7f9bfb79d5275c47c7e189191a2c81119f26d7b784bf147ec2773ac98e82c69956738a041ad5d7bfe8c232ba6017c49\
        7f13e696ac68992fae0f31b2b3e08631525ffe1267649e26407d531c950d7c9172c7656f36a42a8fa6e594eefdb5c5b0008c22ccfaf8eaa3bb666c11\
        015b361e14201109fdb88b627d1fcd45c6dde84d9cd8bf936313587d9f6b
        """,
        "InvalidSelfIssuedrequireExplicitPolicyTest7EE": """
        3082039930820281a003020102020101300d06092a864886f70d01010b05003055310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312530230603550403131c726571756972654578706c69636974506f6c69637932207375624341301e\
        170d3130303130313038333030305a170d3330313233313038333030305a3077310b3009060355040613025553311f301d060355040a131654657374\
        204365727469666963617465732032303131314730450603550403133e496e76616c69642053656c662d49737375656420726571756972654578706c\
        69636974506f6c69637920454520436572746966696361746520546573743730820122300d06092a864886f70d01010105000382010f003082010a02\
        82010100ca47e58a68faf9d724189ae1fd666e7c61915e5c3f39ac25b79facae8dd7d435fde080a4cefd1475fd3fe921d1b6676dd6e35e250ac0db10\
        73d2401b5225ebafaabbd6df3af17bdc0bbba80bd81f86216c0be9011690643f6c2178d47ce635b7834aeae45d34e4a8ca47e956ac1ad8686c23635f\
        56028dcc98f81f03b6fe4d9ca9c3944ddb3cd956dc38733d67d01c5f02b84ef428ea052cd0790d35754eed58f7f98e095c6e41146d0ad31a094f5b63\
        33864a9f5cf6f7e4ce9080e8603f6a33664654c1a10cb6a6dbe39733f7ff77a0b779518c05ce302cf619c709c4c6bc18d3b1905019fa7603360d5318\
        ec10d5a901bc7eb7c36b890867ebd9cc3f41a32b0203010001a3523050301f0603551d230418301680142077fe4c308de2b3511d8fb0f71c7f1d8398\
        0e47301d0603551d0e041604141769dd383cbf04423961424df789a114647d602b300e0603551d0f0101ff0404030204f0300d06092a864886f70d01\
        010b0500038201010006bd1a84cd2c1d093dbfa67ff712b780a1348a986a5794ab39482d273fc30739b655aa43498d0da3b753b12c1e4d1f2da0be1f\
        d729f3b7757cbb734fe127bcda7a610da143d9e6940e71967050a3eb4e297e196dfab26d8c5d665a0580cba1d03f6a9fe7e8e10c4f92d00aaa94ec25\
        923e30544565a1d0d3509c9e539e24476694217313b3f383d8fb4d27eef0d1297d52ca41481ba227deb8422f8c75946814ea58091ddabd56a05370a9\
        5113722e6fe5e6b36ed79b1b9e914b842b03c768df7c818fca2911b6adebae663fc5e1a3e255f4e8a2643826ba8c08e56448e538f0d758e66dc7dde7\
        a30ca588f648d728d57c2623cd5c7786ec849e3fa8ccc0a794
        """,
        "requireExplicitPolicy2SelfIssuedsubCACert": """
        308203a130820289a003020102020102300d06092a864886f70d01010b05003055310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312530230603550403131c726571756972654578706c69636974506f6c69637932207375624341301e\
        170d3130303130313038333030305a170d3330313233313038333030305a3055310b3009060355040613025553311f301d060355040a131654657374\
        204365727469666963617465732032303131312530230603550403131c726571756972654578706c69636974506f6c69637932207375624341308201\
        22300d06092a864886f70d01010105000382010f003082010a0282010100c27cd2529853fd1f0d369782accef95d96decebcc5af2ec57195961d2164\
        34a64fcb3289887c80e2e591dad233e076a8351df569bca2b65aa72bcada59c4686e163fbf561c6adb16065f380d77948a3b7b2e8f05b20158809b57\
        7503134d9334f65ad8dd803575a514c631155b1a20a0554a99f033d652e20253047b2cd6086a4a4bf4466377f400a64d2c516a71a2bb6ef58e720f0c\
        25ece658677efbddfbbad8d9b500cbcd0ea6e08f6992b390830c882f40537adc322c6df031944fee7854e29e014684837cc89543c43ec16296225d7e\
        12f45d36733d2fc4c962d058bc50f13cd20796a8b638a8bc6eead77866870fc324b90dff5ef6820a814bcf8eb92d0203010001a37c307a301f060355\
        1d230418301680142077fe4c308de2b3511d8fb0f71c7f1d83980e47301d0603551d0e04160414490a676156478dd25997af226630517750aadca230\
        0e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d06\
        092a864886f70d01010b0500038201010074dbceefd81f758f76aa1b3e95be3597f5d5756977eb27f6a04d730bd9e0857c3a5d64748905f1757845a9\
        132455e41e1dac024950e150936039efac87db0636e9cd826ad753b5ea72bdf88d6bd8f92a5c45d1e243b94ed18c8a525fd695d322d95568fecc3c4d\
        65c5a74d98b0e549845114169b552f35ee27fc366a3fe3e5f745611e642e8e90cd473b1bcca9866d3c06b49d53f68108b0ffbe7115be729dcc5d8fb7\
        d60620870b048082fdef8b67b874922ff353335944bba54503fe394e464a8f566540f619986d40a13d49780a17a160c4a2a6295cd6684000f97ef784\
        b6e9f03dbdcd772f4646fb95af695f566aa1ec098e64c9f242f9311e8850ddc637
        """,
        "InvalidSelfIssuedrequireExplicitPolicyTest8EE": """
        3082039930820281a003020102020103300d06092a864886f70d01010b05003055310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312530230603550403131c726571756972654578706c69636974506f6c69637932207375624341301e\
        170d3130303130313038333030305a170d3330313233313038333030305a3077310b3009060355040613025553311f301d060355040a131654657374\
        204365727469666963617465732032303131314730450603550403133e496e76616c69642053656c662d49737375656420726571756972654578706c\
        69636974506f6c69637920454520436572746966696361746520546573743830820122300d06092a864886f70d01010105000382010f003082010a02\
        82010100ccb9e90bae58be33e13fe15a8ff7541fe454478378656fd6b50172249db6905c1be758cc9d18e08854e6b4cb2a308f80bf4d597240959d71\
        0871b534a0ed3572a15c5b56501be31a0f1c567d0ade0f1814c391f6bc620da5f2cd34120523215177f273e4fdddecade4e7652928797658f1b4b238\
        2f7519ba7677d61a823b14dd378d53ed2ed704a96616787e202bf8e00a563b19dd3a363a5fbd987e09f524e6b3e766320c344afdf2f349ebc89e179e\
        20955f584aa3de7499e122b50051880fc24ae72c61b4efda6b433dd9360d08164325bf8ec35680d6c4b5800b7de24c15e25f9506a98bc897a1bdf35f\
        1f7cd80c62c3374010d4fb7a6ecb84bb4e49aca10203010001a3523050301f0603551d23041830168014490a676156478dd25997af226630517750aa\
        dca2301d0603551d0e04160414c82e9560b4e0e20760a2f936ca1d7a2ccc6ebfab300e0603551d0f0101ff0404030204f0300d06092a864886f70d01\
        010b050003820101003d78e86ee0e26320f6189af1fc2e6e0c95835a7bc6f114293da3e37b1350ab2397aa8a40f20ffae109016479f37c3b6cc66228\
        d7cdb5f7db29f0b840d082b590e92da4a743c2955dc1abc31e657011d10149acfd24bee44541d9eee8be67d29afe08befd1c813aa31f56bba0c5daee\
        d02b617c602d6a9ecea400d971b69cb602fafc5fa33201e11900e4498f1f7b70e0f89bd104b5b8d8f22d088082d4bbc3e39c3ba151d58274258187c9\
        8717fa64a2aacb9a0778eb695fa14caaced3675fba57ea95f701a960d93cd76bcdf00ca44eff0c3ba8933a869f85f4d20c1f2fbb148103a8a543c057\
        3b381fee204651e74a0220e85dff4685532c76f2d4f3712882
        """,
        "Mapping1to2CACert": """
        308203bc308202a4a003020102020130300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3048310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131311830160603550403130f4d617070696e672031746f3220434130820122300d06092a864886f70d01010105000382010f003082010a02820101\
        00e06b73397fe7749e3f007551be6ac9656854bcb52c21b04647b39b5f4ba30770149933255d1882b957a447744de0455a7dce6d136a66670f064bc5\
        f6b52b4429ae308b93fb5eb8ae1f94f34cc05d554980fa02216c001ca172b2485ad0be6adc38c2f99b08a9929a8cbfe1423e0e99b2a5bc9b8fd0fb5d\
        f018e2cbd6c6ecd80ba21cedec1bc8f75ae32a316ef7cbc29c5bd7ae915b3ccc9e6ad2ca27fc749201df3d140b08ea2de288d291099b0f931934da65\
        5b81bfe22585080c30b24e728c0df8024c1821eea670c2f84ded70046b9e33bd6219a81ad293dd2e7ce874f579aebe7eb2370ab16f326760b78dc6b5\
        ba2d2fd680dc439051d1d96fa26c7f54730203010001a381b33081b0301f0603551d23041830168014e47d5fd15c9586082c05aebe75b665a7d95da8\
        66301d0603551d0e0416041499c57869cb3d3376c299ac44e5b00efeb9f4dbc7300e0603551d0f0101ff04040302010630170603551d200410300e30\
        0c060a60864801650302013001300f0603551d130101ff040530030101ff300c0603551d240405300380010030260603551d210101ff041c301a3018\
        060a60864801650302013001060a60864801650302013002300d06092a864886f70d01010b05000382010100a3a4bd3d2428a0e6ffbb4bcd8504f8ae\
        2534f5c603bf5c142a448bc391f820b371781d908947e5ee42296810663f1fcebf95a5d5332fdd4e3e6dfce8eafbc701f93ea35b398d2d3be3424b88\
        acb933210d796dc7b4fb51189ca115570fb404631fb0039b5ec2462c3c661350d8454662071f80af9647c214d15cb36ccd85924d73d1d285df3e5cb9\
        62a1709c5581023e2bd2aeab52c222a5c9887b55ee14c85848534924d5b3a53312e5acbcd7bbe17cc6f492803e7dd33dd6198e3433a8f306d3f020eb\
        e615a1b2cd4511b02a1617884616172c6ecc965e4559c7dcec76d253df9e76ad3c5ba68bb205f2ba91c5dd262b034c3476e936976e751aac14831c7b
        """,
        "ValidPolicyMappingTest1EE": """
        3082039030820278a003020102020101300d06092a864886f70d01010b05003048310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311830160603550403130f4d617070696e672031746f32204341301e170d3130303130313038333030\
        305a170d3330313233313038333030305a3062310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573\
        2032303131313230300603550403132956616c696420506f6c696379204d617070696e67204545204365727469666963617465205465737431308201\
        22300d06092a864886f70d01010105000382010f003082010a0282010100d6ac389fe8601b9ec40766a4286f47270d14d7025cc1029f5afe7679368a\
        36898c835f4d6a290d263fe23dc3f5c1d2236400134729d30cdd3b92945e88d5e413a45ee50757169f03cec3ab787ef40830470e53e9bf1d746b02a0\
        014db83624f6bc4c869b7bde7b657e81ac8f57801f97e9ed3a1f6458e0e60882720d11ba97d8f44747d82d1dff0d04fec340066f51ded914b63758ba\
        74ef214c40c89b1a8c3cb1357b3666abe9eae4cbd6953025c1b4449cb5e00748b51b065a2f4458d4ea2041bb314e101a18fa8d2515beaa2a07dc0f94\
        aa058485e4ae797a33d8066c9e10ecc3484bef632fcc6dbc04e161aad75e469396de075d9e727ea5e96e05d80cfd0203010001a36b3069301f060355\
        1d2304183016801499c57869cb3d3376c299ac44e5b00efeb9f4dbc7301d0603551d0e0416041495a23c9fc1cf8e680dba7caa403f075758de8a5530\
        0e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013002300d06092a864886f70d01010b05000382010100\
        abbda12bf0aa51050a3e9f772424990101ad52bbb399d4647abcb5efb35a426fc40e58645d1d2e129d874e8c48174309636d0833004647cd7cb5512a\
        6ff5df3bcba9db28354f682428202a53e24c11cb557930f5ab39357835ca4e2d2971f0c9e8b3ee4c7359f4022714299499cce0fa4a8419293d1709ff\
        ef54ebce59b9a15908b0ebf40a04e7a1a4b2a7ea9d4a2056629ad29b097082b06714c356b4e03fba41c343b21d56ae6213c95fbb48f6768f4557f6b5\
        5bab87bb16fe6621160fd1c9d6427c6bfedcea0fdedd9f7afcfb815552549e7f300f902e9fcc9ec5d3c0402de7809c4499bddada52e5108f850388d1\
        b1a0814078ca950959a4cf7d0f2dc1c0
        """,
        "InvalidPolicyMappingTest2EE": """
        308203923082027aa003020102020102300d06092a864886f70d01010b05003048310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311830160603550403130f4d617070696e672031746f32204341301e170d3130303130313038333030\
        305a170d3330313233313038333030305a3064310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573\
        2032303131313430320603550403132b496e76616c696420506f6c696379204d617070696e6720454520436572746966696361746520546573743230\
        820122300d06092a864886f70d01010105000382010f003082010a0282010100cfd199c9c152fd5407dd39de572a54f20c17d59348097392ff5dcd4a\
        02f741e29f303099f1d3ca32ed7f73a76cc951d37c9cc3fcf82fcf2fd2ecb26c0b20f0b331f6499a20b29e96a79f708f9e85e3951c9866d1c531e5ba\
        0fc81a9d25deb44e0ed6f2ab091d0a395534c44c29e4fb8426f0b673d42b4f265060a82fec68f7cd9d9014d8b8e8cba596c89bbb714e59f5699dc143\
        64c79bccf4bea887efe48e5456379cef0623a12636e5a2f5fef0cbc24ce54c192b3e31897866f6a0a78ad5c9ae0f31c1e64ea43d3a72057629176cfa\
        89faa353fc0b168f78840480d25e1c321d88b2d27e928294648b963a2a534792b69c3332c0da4bcab1f0749f4dc33c2d0203010001a36b3069301f06\
        03551d2304183016801499c57869cb3d3376c299ac44e5b00efeb9f4dbc7301d0603551d0e041604141cf77a919fb099379e74c73075ac4bd6217fbd\
        b5300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013001300d06092a864886f70d01010b0500038201\
        0100c6c5a098d1079acedc3c274b5d6ceef98be1285e63e3f1276bcc4bcf4b860d9c2b0eb74b2004a41e3f90697c549c4202281874edde578251794c\
        73a86ef2b2d32c1d5286cd194803e3fa798dc782dda6905b81943728d07386c82fcf5e825cadcf71e308b837eb7324510eda6a7885c24e9eba7ac633\
        c2ad4bb1d26e05dbac625932c19fd0e0d47c707b9b85c00533e880dbcf578ee7257430ca5e8d4bd97111ad2a972b7478a7565420871b61e16c3a1672\
        04f5395275c971a7380c6e4b3d99e76713006d42fc46afbd9f1e0da5978c2febae22efa17a8539d6dd8fcca0e3259385867b290bb670ad3980618231\
        4db95369950b17ded9bef73940a059a15db2
        """,
        "P12Mapping1to3CACert": """
        308203ce308202b6a003020102020131300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a304c310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131311c301a06035504031313503132204d617070696e672031746f3320434130820122300d06092a864886f70d01010105000382010f003082010a\
        0282010100b26f15536366a17af7f3eb5352afb46e77b066ae29bfeb84b6e5edb6d60d9bb309b733e05367bd6ead0e2c26c0e0a407b0f542f09893e3\
        3012db4aa92486577f5fba74abd7df98ed7455b82fe41cce1f0ef5a67c4feea4256fa4df175a43958143871058aa9c319afb603ae3f95e0aa5918a42\
        cdc1b47f38b284bfc49a038b47817169e8937a332f244a685e737d125d131d31b4d6ab5b4fa6702e0cfddf2a376f1a27c4b46d419b6f911ea98d227a\
        5c5f3822c50f635083a05740f2fd52ca2af97041f161e492907e722527ff2b067e76ddcd14f64393554023216a3e4d54a60b06d0fe3551abd63deb51\
        8eb081fb56b2753cae1e8bd70ab3e87fae5c01bb3d0203010001a381c13081be301f0603551d23041830168014e47d5fd15c9586082c05aebe75b665\
        a7d95da866301d0603551d0e04160414fcf48d613332807c7d3587de5f52fb69f11dc112300e0603551d0f0101ff040403020106300f0603551d1301\
        01ff040530030101ff300c0603551d240405300380010030250603551d20041e301c300c060a60864801650302013001300c060a6086480165030201\
        300230260603551d210101ff041c301a3018060a60864801650302013001060a60864801650302013003300d06092a864886f70d01010b0500038201\
        0100908b8628e928de096d64fe5ed3c69cf9a508da9895037c19a072beaff27e917c237ed4da0c5db5d7d6182d8b4dce42c53e1c09d9a41d41fb618d\
        78d76d37b6bc492bad2add3ea2eb30bd938adf0ff7ac2d40c49fcc203324e48be30689ee4c19d240822f2c85ac5dcb9be9a1041bad46a46edc2bd1a7\
        31e638371507dd82083c326cf67aeb70711a3bbf2cfbafbfae5b7cf97b87e21da6fb1bfbc41fbb18df0a28a487de0674dd7d50a5ac868b0f75ac35f9\
        d8ee0485f010731b4d7d7d3bf55be98c471f9f92e96deea9f017e4ce233e4d57fccd999b7f04779b08a74dd70b041f00c443406cddce6aef7ae6b78b\
        db71df30f9faf917fc49882eb245adf0ad16
        """,
        "P12Mapping1to3subCACert": """
        308203e4308202cca003020102020101300d06092a864886f70d01010b0500304c310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311c301a06035504031313503132204d617070696e672031746f33204341301e170d31303031303130\
        38333030305a170d3330313233313038333030305a304f310b3009060355040613025553311f301d060355040a131654657374204365727469666963\
        617465732032303131311f301d06035504031316503132204d617070696e672031746f3320737562434130820122300d06092a864886f70d01010105\
        000382010f003082010a0282010100c4441260cfe9522d3649b1b7fb94054ffacf9c676ccfb59394af38948d26b8a344645dd9852b36e718f9f8ce8a\
        6a4d47906c4fd2179600bba8af4ac43f3357e16e335db15f7994732ed61e7f9bc58b1dc9e6155355e2899dc82137efc893644322e6eb726f3ead0287\
        5bd7f4d6e7f14b43fb6dcd5c02e790497f9f431e1668688f7f06b7848d4fa167c36467d97ba61bfcf3b01c8a70108f20b66679fbecf8d93c4179792d\
        164f3cfaa9a30f3166dc42fd68046a16d3af0959eee2464735b1dab6aea606c615e567893043668a1263d1b6ceb26c31aa6720cab37e8d30a487245a\
        948cb085975d388cb0e42aa707a10bc14e1b12181c4374aba209bcb03258010203010001a381cd3081ca301f0603551d23041830168014fcf48d6133\
        32807c7d3587de5f52fb69f11dc112301d0603551d0e04160414be7b1393a1e49bc5273c3053d7a5c9e65a967a34300e0603551d0f0101ff04040302\
        0106300f0603551d130101ff040530030101ff30250603551d20041e301c300c060a60864801650302013002300c060a608648016503020130053040\
        0603551d210101ff043630343018060a60864801650302013002060a608648016503020130043018060a60864801650302013005060a608648016503\
        02013007300d06092a864886f70d01010b050003820101006c7d19cf3773ef32a90091ddd1eb8e58b88fd19b34f3ef7e77e246ff0b15ad4c1a248165\
        e43fe5056ead30caaa90c11140d2e85d6d4f31fd23a007a8a316a924073273cd06f8212f423a27b7be65f51b305ce78e243afa7232a00df2744aee3c\
        f1b276d9800ae3fcb08a264c5d9fe415b8c5ccde95694b528cb1f20752ffb666a150c0f57d6af5474e95165c2d681e0c13204745d61dd24afca4f10a\
        4ed229bcc62f81b1dfa51a9ec8219f293811442b809cff13d7a5da8eaf4b3e426fdbf4231d6a5381e44a03b75d5ab9841f4550726a47620a0f308911\
        dee12ff3f93ccddb08d780073a3e73527f66b908052b8ce7523bcdb299aac78fb1e12ff716312801
        """,
        "P12Mapping1to3subsubCACert": """
        308203d0308202b8a003020102020101300d06092a864886f70d01010b0500304f310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311f301d06035504031316503132204d617070696e672031746f33207375624341301e170d31303031\
        30313038333030305a170d3330313233313038333030305a3052310b3009060355040613025553311f301d060355040a131654657374204365727469\
        6669636174657320323031313122302006035504031319503132204d617070696e672031746f3320737562737562434130820122300d06092a864886\
        f70d01010105000382010f003082010a0282010100b5218553081a896585e5f52310bc0547e21241b7806eba1e92e1202f372765ae35979a019955d6\
        fd877021ad256c8f1311875b48928c3e68ff541662d6a116919306ec091e4ba657579217359af7cf9fb1c9480b58d95656f17914c3a2f68cac01ef06\
        dcbca4cdbeda1142c3992109174f193b60402a6c2ac076f961e33f4298a0d9745b479b0f79b1576c23c782d0c2db5281160d5107d998be4bdbc9eaaa\
        28d8afb5f68f6c372cee5e8b4395788f17a6c2e6c6d27fdbd78ecf8d3bf96ad705b0ca336d8f00c115e15194aff344374e97254f06d6a1a0aa73d273\
        740955378632c0da2c26bd53b88396ba8e4d147bd064cac313651377ac02b155fd7b58522b0203010001a381b33081b0301f0603551d230418301680\
        14be7b1393a1e49bc5273c3053d7a5c9e65a967a34301d0603551d0e04160414005d393e0fe5aa2a5e2df6ae682aad339b3d9b73300e0603551d0f01\
        01ff040403020106300f0603551d130101ff040530030101ff30250603551d20041e301c300c060a60864801650302013003300c060a608648016503\
        0201300430260603551d210101ff041c301a3018060a60864801650302013004060a60864801650302013008300d06092a864886f70d01010b050003\
        8201010027a3eeb09cacaecd2aef05161d917f72147af70621bafbd14b2c99bfb26e91c24a09e23b96f6a8e1ed472e0b506812bb80d6f28269c10362\
        0df4b8b852024b65dfc352c89a963a5b3b28a0c68140e2d49a90df48d716defa7ddf475ba9672a4a1ab8f418a378435b606b89e6726ee9772dc5d26a\
        e0291f74b50b22dcf4e7badc30f67fbf4afa5a8962cca6f768ea305964798963c27e02ac2bfa6303809164575691079170566da58f6ced3dd75ac620\
        cd0f915522ca3fcb6ecbe6d7f9b5f3a63dbf150e7591a85dd574a2959d182215ab47ba1d4352c8765001b8d98870101c4ce3619698ebcf1f549247a6\
        0aabd67f88501caedb7ae0eab71dc94a22cc6a49
        """,
        "ValidPolicyMappingTest3EE": """
        3082039a30820282a003020102020101300d06092a864886f70d01010b05003052310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313122302006035504031319503132204d617070696e672031746f33207375627375624341301e170d31\
        30303130313038333030305a170d3330313233313038333030305a3062310b3009060355040613025553311f301d060355040a131654657374204365\
        727469666963617465732032303131313230300603550403132956616c696420506f6c696379204d617070696e672045452043657274696669636174\
        6520546573743330820122300d06092a864886f70d01010105000382010f003082010a0282010100d0687ea250c9b432865a18eb04c519e5960d0abb\
        f7149c8d835c192ddc81b94ed7d0c361afa0c3fd7fea9da2572ecdc519d945408648b5e27f975758e682135a22c945816ddd13a0723530096c0e65ef\
        e0bb0671e273afae7d69e491367ddaab6b90e0781ecc07e7bcf28bf8eaa7153c9a5c3f1570fc28a6d912a025631b7a8effa3bc5f9c52237509665f8f\
        af429e6906692c95739d471c74644e887354633b7f360931a8fc6eb20d727cb96fd7329397c8207f58f9b976e9df4e452d500a58510d4b4227362665\
        81b49e9d7c20d75d01c2d0508c4d5c491983e713eaae6ac20ee341cf5335d6f0774c21539492d805c8d3fe49f9e9ef8f3f47e2c40772c00102030100\
        01a36b3069301f0603551d23041830168014005d393e0fe5aa2a5e2df6ae682aad339b3d9b73301d0603551d0e041604145772bf5eacc68d781b90c0\
        9f9446a4fe1e53bc5a300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013008300d06092a864886f70d\
        01010b050003820101004d3e5a49b5a952686d2e8b8f802edaf137d82b842fc1f73a2de3bdf4442111fcc3216462b1080cd9d5d722aa31a62dbe7c71\
        eb6535b4c24ac170c760436d82b7a0643565f71b4562f363dd55d705f796c91fe1640f5bb2a7f9281993a293c2ac00f106066e1969d485f70516f518\
        5428320adaf00995c381da0e69bd2816af6047a472509fcc6e3492b01cea20b7bbb0f1b2edb6ca5fbcde04def57349707f252a5ddab0d80affcb2aad\
        a98e7147463ade106110dc1cd053aa95046acd177189e5f439dad18060e259474fb9e5e6e9d135203eab6a216091b3630d2f0ff70e89213029558536\
        95ff85ca471750f2556d7786e1f423b1bc6b8c414af5a50976e3
        """,
        "InvalidPolicyMappingTest4EE": """
        3082039c30820284a003020102020102300d06092a864886f70d01010b05003052310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313122302006035504031319503132204d617070696e672031746f33207375627375624341301e170d31\
        30303130313038333030305a170d3330313233313038333030305a3064310b3009060355040613025553311f301d060355040a131654657374204365\
        727469666963617465732032303131313430320603550403132b496e76616c696420506f6c696379204d617070696e67204545204365727469666963\
        61746520546573743430820122300d06092a864886f70d01010105000382010f003082010a0282010100b8e7a07afd08af0ff19629291e4fc531809c\
        63de922269434b44410da4c99227bc7a10b8d5cd9d9f818059e4f1a059f973e8e843a76a6353e8eed780e7d6d83f85121e8add7d42a1ed48c3dfa34f\
        427cdb7d4e0655499592c6f47f93dd0014274709981fe01765a09f4b7ed646ea207bbf97a94cdadd82e0637db2d4587d54f351ca07067ef6e1c98bf8\
        4b64feaabbaf73bd02e482c19411adf9d78ab6a0ea9e013eec364464dea19f71fc16099ef0000f771e3c24d4cb8b86a921df406a0d0147b30c6f49c2\
        36dcf8eb7722fbf121703dc76198a1ba8650fa40e5176ff340eba486779b06952fdd566a0ee0af18950064f46b0d146874ae5067a052c9f275cf0203\
        010001a36b3069301f0603551d23041830168014005d393e0fe5aa2a5e2df6ae682aad339b3d9b73301d0603551d0e04160414f29e51ca015bbac7b6\
        daccb67a41aee25213d734300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013003300d06092a864886\
        f70d01010b050003820101006d758309b73b8496dea162dc6cef605702dfb6bb63ebc69c57b67e26ad20896efd3a2ad3c53399cfdaa6ae41e2559f8c\
        97911dc98f1361c849073c73b659749a96c273c8f8b5d8a7e87ec8e57ebff919d3a7738137aca59fd5fd029d62253cc0b7ccb42b42d1e79cad00c6e8\
        401befed0cdde406965772cfe547b541bad2301c32e4205e533eb02a4b6b8335d49ff50c366b9fd3589a100b7f19b86b4b10b811a5081773f71f5bbf\
        4c8ffc270dee29d2a708c97523f146c5e27240be42a89f5a8c5a190a945c60a148b6e3f3af71c8a5c8ea6a265307fa895c22ce42be157361c020eb6d\
        fde57615721cde982a8bcee9c288e7763379f05bf1f741192243a232
        """,
        "P1Mapping1to234CACert": """
        308203f5308202dda003020102020132300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a304d310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131311d301b060355040313145031204d617070696e672031746f32333420434130820122300d06092a864886f70d01010105000382010f00308201\
        0a0282010100e843cb7b7eea39311d0fac544042f2ed6713ffbdb91401d1b64fcee3a1209f245b2d8d554f0ff9e3db501c401e067bc191f8c3d5ceb9\
        24730f14447afcb5c7bb5053ec45df6da44f36f14506bc4ee7dd1d2d9ef3917820abe657fd10f00acf07304b0eac66bc83ad726981480a44e5302c02\
        fa058a2bd48f423dd34be6057e498f164176d80488b6da86f903f2cb9047c78595d64db5b23c347628e1f55d59fad67a7062c6569e3dd01a2fd6cc9f\
        733f054e68ac71a7174cec1d86796ffd715af94453a8377baaf6a289e61edd5ed6ee3d71d28908444371661d6088a53401c6c07a17d88265d54fc3e0\
        fc51b8a31859e1f7e599f8086be93ab467f52a60de950203010001a381e73081e4301f0603551d23041830168014e47d5fd15c9586082c05aebe75b6\
        65a7d95da866301d0603551d0e04160414950b01a94978aa76da7f090dac8814f9f5f74792300e0603551d0f0101ff04040302010630170603551d20\
        0410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300c0603551d2404053003800100305a0603551d210101ff04\
        50304e3018060a60864801650302013001060a608648016503020130023018060a60864801650302013001060a608648016503020130033018060a60\
        864801650302013001060a60864801650302013004300d06092a864886f70d01010b05000382010100450aca496e71a5f50034546aa2904dc9aaf11e\
        e77e218094a3a948f761739d6c7177073b61609c66082f1cf19010023efc2c372d3ced847684b6debc3de07c76dcc38e332f76c680987a98cd59f7d9\
        31d4a0c543017860954b0f88ed33c6f36737e21fe746e9e01dc6793a01b8a7b8fb0d2888e9f6e174ec63bcd3f0d4c4e3619776e9031c82a9ec2b84ec\
        d280afdad887b0c5885f7d8865966a32bb94347adaa496686b20db0526f1d1e72eb1ff71c64cb6237a1ff23fc40c35ae8c24934bedbe95df3d5351e6\
        c0b886b38706107564593ddb3295c2e2f87a22887b31671318a1a81f4df89a93a032d1be522c61f2e58e9aabf1971db6196b4bcd9f0d0e1d8b
        """,
        "P1Mapping1to234subCACert": """
        308203e6308202cea003020102020101300d06092a864886f70d01010b0500304d310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311d301b060355040313145031204d617070696e672031746f323334204341301e170d313030313031\
        3038333030305a170d3330313233313038333030305a3050310b3009060355040613025553311f301d060355040a1316546573742043657274696669\
        636174657320323031313120301e060355040313175031204d617070696e672031746f32333420737562434130820122300d06092a864886f70d0101\
        0105000382010f003082010a0282010100c2aa8fdf908d82a2b9012eb93cf925b907655ffd5debaee8c87e82ef0deee6c4ccd552c8f77d0819520783\
        ef21b4e7a27c38b69a5765fa02760648e47f223926c679828680c13591e07f19a3a080414ab59aa18cee70b3a93e1c5b453a0133af0e575612ec9b89\
        c8d64d3a4a560950ce9c35141aa65924038ef4a294d9b5bafe659a99ca2179bb6b410b1250026a6ad2817770c5832265f6da15f1b5a020dc0d1cf24e\
        1bfcc699f5eb3345e94c2e9c718a8ddc59c13b5061b87bc0993ef1f672843f677dfa78d5bd22628cbe5479f1b68b793bdd60fa16c2b536c0f54d488c\
        5bc475b8e6c1583252a7bb4c9e9b11ce9598c4dd94ac1f437de8ef858c025bad250203010001a381cd3081ca301f0603551d23041830168014950b01\
        a94978aa76da7f090dac8814f9f5f74792301d0603551d0e041604140317e59500fd2a3978afcb46f64098650a02edbb300e0603551d0f0101ff0404\
        03020106300f0603551d130101ff040530030101ff30250603551d20041e301c300c060a60864801650302013002300c060a60864801650302013004\
        30400603551d210101ff043630343018060a60864801650302013002060a608648016503020130053018060a60864801650302013004060a60864801\
        650302013006300d06092a864886f70d01010b05000382010100016c5f1f67e69ac8d10f2ba218a301dd0e6a423728974a1946b8c6d66e24818a5ba0\
        91707ccf5d6d83f0bee43d7075e0e4e7bbe972b9abeb7a6303f355709b29ea73851ac0530349764d0e8603a62a93ca6d9bc9f33f7b43eb429f0f3bb5\
        f8b7747860a4c780568f01ab381b7b4b92bf1bfb5301741af9f6749cd3fe5869f7d2f4737b4e7925c49272882635c4c9d2c60b0639d86f1c858e96f2\
        3ac7618ae746f85b9f19c2073fef9557ffcb58a03cb760e031be1e8c57698a185657c4fc7cbbafca49952610f841c57867e4d34d6f774230806b9a0d\
        5d6873caa39ee2ce062e53bb8d9c352cc107861f0ced0dd222b1060c0ff57b13aeb6f8a050043cc74784
        """,
        "ValidPolicyMappingTest5EE": """
        3082039830820280a003020102020101300d06092a864886f70d01010b05003050310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313120301e060355040313175031204d617070696e672031746f323334207375624341301e170d313030\
        3130313038333030305a170d3330313233313038333030305a3062310b3009060355040613025553311f301d060355040a1316546573742043657274\
        69666963617465732032303131313230300603550403132956616c696420506f6c696379204d617070696e6720454520436572746966696361746520\
        546573743530820122300d06092a864886f70d01010105000382010f003082010a0282010100a688630b8d70368a30b98ad3292555d36c75e182e0f0\
        650da67126391666769cfb8ed89069da503ac941bb7c2bb14ca782d6619239e8f8d4fcfccd390e1a25c2fd4b43cbbdf24212493c7167fe46bb1f30b7\
        52520ecd16d8de75e0f3db2a22b3b8c052ca52faccd5591616a5c9c395db0f0acbff4bc886a1e1ee3c8aeb8b275223f40009ba920475af76ae7d2d7f\
        4308e8cc89111a63f80b19bff06cf3e62b3891f07636e691f3113f8bc06e6c033c4e70322175fa872f7d4e5cb25d20f6b5cf1d9714ec903f25b7a218\
        c34370c0d4e2f51aaae3564a90bb62c5ab1ed34a3eb37e399e801c23949f2dd9d329733acd4c28a09cc15bf6affbc0bb632aa63a34b50203010001a3\
        6b3069301f0603551d230418301680140317e59500fd2a3978afcb46f64098650a02edbb301d0603551d0e041604144b8230f532a9fdfaf686c26de4\
        d733bfaaed5115300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013006300d06092a864886f70d0101\
        0b05000382010100521bfa8f851ade9dfbe26492bf93135a27320cda9a55ab761b0b16e3480a732ffb6a3c510ab49bb0dabed4940634e6bab3699c84\
        d6cc56bafc9e9ee6fa7ff2bd0424110571cee5c3ce9d64b5e36c7d928982a8350fec8ec5e299e9b57029f27c9cf1ea0bce6b0e27c76566fd9a0fffe6\
        212a05319ebd7ef7c892efcc00e6424e74a4b3508fc93f689807d3eb37673220df93f91895901615ab3dfe99b5e99f3c40ff32d33fc832bae2d7674e\
        2cc9c5c8a341cbff535cd6687ff54f9240f691e27a7901a73146a65c8fce2250495eabb70188940cff4541bc4ac63e2e4ceb52d4c86b65b02d4c023e\
        ddea8f294f764fc6056a60ab035678f379583b99ed63afd9
        """,
        "ValidPolicyMappingTest6EE": """
        3082039830820280a003020102020102300d06092a864886f70d01010b05003050310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313120301e060355040313175031204d617070696e672031746f323334207375624341301e170d313030\
        3130313038333030305a170d3330313233313038333030305a3062310b3009060355040613025553311f301d060355040a1316546573742043657274\
        69666963617465732032303131313230300603550403132956616c696420506f6c696379204d617070696e6720454520436572746966696361746520\
        546573743630820122300d06092a864886f70d01010105000382010f003082010a0282010100af86e2b157a3af0518c086bef9f212968b6e887c5776\
        6863a074319dd3fd62e30ad6fff9d2dd1f2656299c8641abb91c75941d0ac840589801348667a9dd23f06a9936c5b7a3d142fd5a02ee6e67c7bf989e\
        b00aa7fbf8051b236b1f1f7fbb3a7e51afb6e415066310426dc30820dd3aa8c4d4d5d645fe7a8d08f4cee2ecdd807f55567407908fd358b9ab4fcaeb\
        ab8e2c97239e6df09e5d97951b62ed0dcb9b698749968e0d24f3c4d79ceb5cf0712f89b4a4558f1de4d4704c83c09ba55231665ff3488d417bcb2be7\
        2e5a4b0c71454b30386d52ce874ac8d954b2d9a7358b3309c748039e297b0b2911a1f824c49f679a372527ca47b4355c4ca466a6cf9d0203010001a3\
        6b3069301f0603551d230418301680140317e59500fd2a3978afcb46f64098650a02edbb301d0603551d0e04160414b35fdb41029e09db517ad58c3b\
        ed6cff0a6b1202300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013005300d06092a864886f70d0101\
        0b0500038201010069527928447004665846ba60e9602473c1ae3b249a98b619c989c6ab2219513e993aa7e264c5987521239f3adbdf8bd0292cd81f\
        3be56bd8cd4f77b9d67dccdb59c98a69ad90a9c314edcfebf8a67fd6ee24375d813255bc4d8d68d2493b6c1b2a8e936deaa01d43e76b141224ec2c66\
        689babb89c52599abaf842b2e8ccde6625d43ce7ae8c36b1a8edea8b140ad62a6121930932917c2ecfa9f58fca6773381eb52d78abd8098dfb433029\
        0b7db2666b8ea23c493a6d7e904577af36fbf5d0397a924bda79b6a0bbfcfc2f2083b735bf84a95d4a11fddea180baaed636420c53cc00dd45bf67a2\
        5b0539b15d837126386ecee3cb1cb7a7785d24b88fe8a42f
        """,
        "MappingFromanyPolicyCACert": """
        308203bd308202a5a003020102020133300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3052310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        313131223020060355040313194d617070696e672046726f6d20616e79506f6c69637920434130820122300d06092a864886f70d0101010500038201\
        0f003082010a0282010100aba7a20304f50aaa5cdfc01af030cd3ff265ca572a20301979c63458200ccf0acd0cc2fed190441b335048b18b5b48982c\
        149b657604b5bb6ca162496a81c4ec1d92bb36b04bfd095eba065ccdeda0ba74a5bc0616daa3bab7d8daa66b30679ffc97685389ad13ecfecd93d95c\
        05b0e2f878cd0d1a998256a56ff817bdf5a7b16c4ec40892418df97409eac579792a592c714eeebec42e6d306635a407b03af1a2a4805e73191bc772\
        b351b7113e449a9e85bd80592d2610a8ada75a42fcc4521b6ddbab787a43d407fe1d61434e7b65673c3555bd8c5ef9b3d29605751180ef9283ed24a9\
        2c49790625f03cb305fd41e63195a1a95ba0d0c949ee65a5d549330203010001a381aa3081a7301f0603551d23041830168014e47d5fd15c9586082c\
        05aebe75b665a7d95da866301d0603551d0e04160414687314e00b34cf7240da9496d615ab7aa46f2e8c300e0603551d0f0101ff040403020106300f\
        0603551d130101ff040530030101ff30110603551d20040a300830060604551d200030200603551d210101ff0416301430120604551d2000060a6086\
        4801650302013001300f0603551d240101ff04053003800100300d06092a864886f70d01010b050003820101000a4b94954e4e2e704ff574d02c9742\
        e1c6762f52db682bc09d4483e595355320c03c772cf98b1b8dead94f5025b7f2aa9d5c83f69be452e49c7af8e3bcb0b27d21aae2c96b57c98751505b\
        32eba6bf9abed19e09d8f16035722f7711e2211154abd035f3d6624247d4c527913d42b83376263ced2269eb92d1294028843c6b57713609bd6b1f06\
        3a3f9242cc7ce05c440f6c02474db8b0e6a320720f56fca16d63d03106dd2554ae5542e3b1fb860f2319c8de9ad20479b814353179ac215ae7c0089a\
        d0b4c7ee48ee76069b1986bd30991456c7198aed358d90587c3aa968237831691708dbdff6092ccacec7a01bc5946c879b7dbf5e216b54a62e7c191f\
        88
        """,
        "InvalidMappingFromanyPolicyTest7EE": """
        308203a43082028ca003020102020101300d06092a864886f70d01010b05003052310b3009060355040613025553311f301d060355040a1316546573\
        7420436572746966696361746573203230313131223020060355040313194d617070696e672046726f6d20616e79506f6c696379204341301e170d31\
        30303130313038333030305a170d3330313233313038333030305a306c310b3009060355040613025553311f301d060355040a131654657374204365\
        727469666963617465732032303131313c303a06035504031333496e76616c6964204d617070696e672046726f6d20616e79506f6c69637920454520\
        436572746966696361746520546573743730820122300d06092a864886f70d01010105000382010f003082010a0282010100c5f5ee6aa35a16b55548\
        f8e7c5416d190f81e284ab9770e6721eb09273f51026e7388a71b9fe0f022c29735d7f60c529ce7b2444a26e64d4063437e5bfca7c87df595b28f559\
        bc1993fe730c860cc856aebdd5ddcedf0488898107e383a2c0cca1918fa60911deae1d0b92da485f97e7992d05bd3d706005458840ab14f08e47670d\
        b2f28bf0a64ebada0962d2069ccd90b4a71461f758870a4aabeddfd5a7bc9e512b961592f06227d02ec4f31d473dea023c0a0f06e33d043b1ae2aed1\
        b50f2f90288bfbb98c31fd36981bd8eaa75d3caf8ba42bda159493146159c17ed3f934145e766d61116323468c59a8e65fb3464188f00eba239f4bf4\
        ed43268cb9a50203010001a36b3069301f0603551d23041830168014687314e00b34cf7240da9496d615ab7aa46f2e8c301d0603551d0e0416041431\
        8b88936e77ceecbbe4472cab95a52cfad2b375300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013001\
        300d06092a864886f70d01010b050003820101003bdf447d60057f3da9ec50a664cb884de66d914226cb223bb530d1fac6a403d13ec192ae1a3f5990\
        4eacd96e4ee7eefd6170ba4bc43643427659d404001d097924d8cb3302a0a272fc817d182c8ca95d715e66dc54ee8251cdd99534fc5399c9cf80b70c\
        9bab8f551191efaa95d838618125985780b87b022e106d5997ac786b327978e90be71a75c8cf5aadaff44fe946cb080eaf4e93d3eefafca9b0aebfa4\
        17e7c75e46f9afcba7537da5bd2a48b8a2b19328c470de80d6cf60e81c4591fa4d573654b97a61628032d28964300bd45a6ac078ccff8cff59ab8066\
        abc5072c6985160e32e7e7e1e8e5774454439370735fc5ae1b8d2b9731352188030e657f
        """,
        "MappingToanyPolicyCACert": """
        308203c1308202a9a003020102020134300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3050310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        31313120301e060355040313174d617070696e6720546f20616e79506f6c69637920434130820122300d06092a864886f70d01010105000382010f00\
        3082010a0282010100ee5f8fe086a189ff20e0e6026293d5c1b989aab1b47e70d1fe83419559c2d7417fb898982ba6b5eed09570f5d31de0f73755ed\
        bef899cebe213e7cbe17c0e8540c98b0140f9f9a50f5872182bb2731fb939a9e8d186b7ee244d6d8af7b030807f9c4709b8ff9c5982c2994b8754552\
        c9276cd95975b4bc4aec31f59eb8d2be27833b593a87a3e27c767f9df548d02acf3fe8f0acf754965a7d94dbfa232af03b8800116533561c2eaa7104\
        aca0c0ec50cb08c4bf306e48deb589fb550c377dbf2199518fb6fdece6dee6f99752d72754e3d3b6628f17b0ab72dabd1270313b3eda64e6d8eaa018\
        e8e26f68d08b0356211f136f4800959ba51d5da31eca8751dd0203010001a381b03081ad301f0603551d23041830168014e47d5fd15c9586082c05ae\
        be75b665a7d95da866301d0603551d0e04160414142ced93f11e1a7015948b2d93b498d2b70508ac300e0603551d0f0101ff04040302010630170603\
        551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff30200603551d210101ff041630143012060a60864801\
        6503020130010604551d2000300f0603551d240101ff04053003800100300d06092a864886f70d01010b0500038201010031eed869c980405dcd1b7e\
        3d27e4cb3bc072d9957ad664b445a1ddfcac03c2d3408d253c1378bacd502b0eb5a3d2ad3beb2c56cf37777385e65dd7be43b88a51f2bd3e87cfc6c7\
        e695ec90c997a98b9bac92379508e7e7c1a88473720940d2f1b6110cb7b54f0cffb7c54684bca243035092773ff21eaafe842e8a507bf780074c33fc\
        e27a7baec4f6e17f772ce4f142811d657841d20bc12bc1448f7ec5d7639b781ff77ca4425b4918a3895e06070fc391bb8e6eb3ea79630a0be7eb62c1\
        a2c20d7ba7f81b2fbe08b1dc4d55b73ac34e22b81206aad9af425f030ca43967ea24609f39019c3883fe3321641872fa8eb4bc5a72e833f6f82396ba\
        34e05f9b35
        """,
        "InvalidMappingToanyPolicyTest8EE": """
        3082039a30820282a003020102020101300d06092a864886f70d01010b05003050310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313120301e060355040313174d617070696e6720546f20616e79506f6c696379204341301e170d313030\
        3130313038333030305a170d3330313233313038333030305a306a310b3009060355040613025553311f301d060355040a1316546573742043657274\
        69666963617465732032303131313a303806035504031331496e76616c6964204d617070696e6720546f20616e79506f6c6963792045452043657274\
        6966696361746520546573743830820122300d06092a864886f70d01010105000382010f003082010a0282010100caf5d5eacfc3cbcde7bf7ddad135\
        ac55bcde7cc6d641e7e9730b1c499990874901241b3bf651793885a2dd578be2ba3e904e9866dc490f2e5cbc566550a4e1f2300fa6b4314d899b2e68\
        1d615de1da839ac054ae809b862539c2b0d6bf8f7357a6a93e6a8f790acbb0dec5574730ac5a92e98a94ecc1da06412846516f4fc172bf20dbd9261a\
        31b17555cdc63d6b9d0503e852af2ac29058ae201f940dcfd9d3b86d39ebd3d5c36715761466c7e9c56e295a7012b10715867bef292780ff557d340e\
        7578728120f48d6bc2813aa0e635e471d7f2c93d73c5b5521aeb0cc3e941877c0124aa348495aad10ba9ec6424155d3d9b4893323d6f85b6ac1ef042\
        3c350203010001a3653063301f0603551d23041830168014142ced93f11e1a7015948b2d93b498d2b70508ac301d0603551d0e04160414a2e47cc13a\
        3151f24a726eb183e05e924bdae0a8300e0603551d0f0101ff0404030204f030110603551d20040a300830060604551d2000300d06092a864886f70d\
        01010b050003820101004da327e3418977fb7e203ed6305ad4d58c4e2fc592bb7b877e4989c514afa186b1f992ef6d941cec5c9eab319b6d9aaaed38\
        1d895df66e0503afe7b4f4508f5b83c36e85337afdb0f5ca131745f8e86e7ea77b0028a213829717de017b9a0793a60fb5f6ccc68371d42ea026a02b\
        e67a8b2c6c6e57f35f50a1f6467bd4d900d5359d4c8e5a28b9bcd3b4478e46b5672ea221f10b77a254dad5d618d6df9b02679aefebf255deda2be097\
        43f8920b25695fea0c9091a1dbadce2d71ac9e25cad40ddd1d67f98e00512ebe5a5107b8a6b159fdc80cfa015ed1035ef3c39b82b80a1cbd78389c36\
        d7458a1dacdfd7140a12b6ab264f4825e1ff9f066ae3afcd867d
        """,
        "PanyPolicyMapping1to2CACert": """
        308203c1308202a9a003020102020135300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3053310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131312330210603550403131a50616e79506f6c696379204d617070696e672031746f3220434130820122300d06092a864886f70d01010105000382\
        010f003082010a0282010100ee2b792a0aa53a6ee4831dfbde276c75b36e5923f6b22e8eea528a6528f3fc1fc447eccab1ba37d3f667a467a98210da\
        82c236cf5a6f5d93e315c697e634e13ad2a72a2074d02a2519940bf4e325e760587c757cca0b48e852e8b127ba27c03982baa7362154aaea4e00c4b5\
        323b0b0c9b2c322bcccb3d4c99bd0506a5f324e077a4c0929ef82c2ec33ead75d961327af522597efe16df5886c9141eaf9eeaa0888a613ca92ee06a\
        3b64b46da63b27ffe0d38d2a49abfbb3398087e2be025b1eca17a4a3d058ead0d6e241527b60ec853be8bc90fa759ba49a38752152e853c2c1318cb7\
        ff6ded29abf1904c970586eb17932325dc9f1c3ba5488c36e0fe64cd0203010001a381ad3081aa301f0603551d23041830168014e47d5fd15c958608\
        2c05aebe75b665a7d95da866301d0603551d0e041604144703272f433dc52fd992acc7d276d033c6f977bb300e0603551d0f0101ff04040302010630\
        0f0603551d130101ff040530030101ff300c0603551d240405300380010030110603551d20040a300830060604551d200030260603551d210101ff04\
        1c301a3018060a60864801650302013001060a60864801650302013002300d06092a864886f70d01010b050003820101004ce673afc71438c09bf057\
        5ee8d57cbdf8c475ec43a1efa39062407002a26a602161326b9370650383707e298a0d38501914835e1df556b20d489c8009f051db00bcbded1eac27\
        4da7dc907326b182528a0d31931a4ec966ea72afd15471a7332de92d7193ad7da3a48ff4d5f61d13c101e697282fc32692dc937f9d45bc6246421424\
        d2921a08784ee5c1d40031c805da305adf06df5cf82affcf1aa699ca00c2d91d581b96ed37c109e02486a766c65f4a0c24eb7617b927bd556b205346\
        1f8bd87ee5d2c6e43bcae99a91f4b8d92e38fc44bc5be1678535bdee222ad7797b5a1e174ef81f847893e387716d7f6e5071fb4c9a89abfae28db17f\
        d330c4bace
        """,
        "ValidPolicyMappingTest9EE": """
        3082039b30820283a003020102020101300d06092a864886f70d01010b05003053310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312330210603550403131a50616e79506f6c696379204d617070696e672031746f32204341301e170d\
        3130303130313038333030305a170d3330313233313038333030305a3062310b3009060355040613025553311f301d060355040a1316546573742043\
        65727469666963617465732032303131313230300603550403132956616c696420506f6c696379204d617070696e6720454520436572746966696361\
        746520546573743930820122300d06092a864886f70d01010105000382010f003082010a0282010100be3f63722f128717100f8d6f928ca01b21179f\
        2212b5c2bb13880ab1c005f215d77b0c6af5c998110c8d35bcf632602442c7e3782f54bdac30be9a687ecf20e5b0cf5c40e680a45e90f32a0b5b6d37\
        90921bd9159ac482f7916869419b15559fdf78c68533fdff4e5a632650935f21b9ac1133f63a2b15fe2068bcea7ea44e9688d558d37ba33a746927b4\
        85be8fad3ca61cec40efabbc6a1cf8d6537373336fdd481fce28eeae1631f771b12af33ebb34a4733ea29f51da35523d1186ff0e07aa867396f9e357\
        951055c48b7c0626fb013a1fb814029cf473bc2eedc726c23d7d4a377d84cb77a786546714d5de19c11d11c7af4952f0099e8a91e07e7edf81020301\
        0001a36b3069301f0603551d230418301680144703272f433dc52fd992acc7d276d033c6f977bb301d0603551d0e041604140864024ea177726a390c\
        9ec8bd777c3f1cca0b7c300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013001300d06092a864886f7\
        0d01010b050003820101004c49a49d00a80c89bec7969a28a32f83bbb1997bd224632a7d5c4862ba068e1ed433743d3b3d2e245148e3b63ffe46301d\
        241ef6499072e935f4319a16873e84e199fd5f01a6c563c0b3647021c57b2022eaf59be74e1a02935ad435124dd86509aca01a1e79c9f1ea65a45cbb\
        a5ef97b925f7f819ae12c07c718f9424c2f70d1de97d23f8e48f2133860fe9ae42dc74dd2e27fec6281d9d3e61043ed42035d33317c1145b9f7380a4\
        af938dddb4518102b3915dfe14be7b756a81c1e655f3022659f5bff015c9561a374e6ee18f69b92a5ec6c6e6a2727542f738c2d36c525f6cd66ad940\
        0bda90f0f79ba961dd342b7c6be20a242fb836b720852354b3f791
        """,
        "GoodsubCAPanyPolicyMapping1to2CACert": """
        308203c4308202aca003020102020116300d06092a864886f70d01010b05003040310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313110300e06035504031307476f6f64204341301e170d3130303130313038333030305a170d33303132\
        33313038333030305a305b310b3009060355040613025553311f301d060355040a131654657374204365727469666963617465732032303131312b30\
        2906035504031322476f6f642073756243412050616e79506f6c696379204d617070696e672031746f3230820122300d06092a864886f70d01010105\
        000382010f003082010a0282010100c872312e48cd53b417dc062b9142c6c14ab2d37b8b72f6d41074089edf41a7f3e05d55fe0aa5fb0d7e2717e06e\
        99f3b7359d6f80f3bb7d8ae9c368a01fedb0801fde79b979c47846ceeae334d2897f54638a493454383b1d51e91281593be2d08fe195363e369a4ae3\
        105f73864f06cf5f8aec8f8cb1d34de2aa89b1abe43bdf6c64a87cb6e95e15151a91449d30303c2eb25b420b1fbd582b3b6fc06222303e22db4910ea\
        84db1edc7838ffe73dad0e5f031501696ea3e60c8d0dba37c7d66fe1fac59ad2aabad452cc21d37cf5cfb0f76e468ce443d9256063b0d810f18967e3\
        4132584c448e157c1a992e61ba2f18f09e15ba79e093a585b6c7b7f95493410203010001a381ad3081aa301f0603551d23041830168014580184241b\
        bc2b52944a3da510721451f5af3ac9301d0603551d0e041604145b737999e3ae06d38aa6334e1478e4a01db1e4c9300e0603551d0f0101ff04040302\
        0106300f0603551d130101ff040530030101ff300c0603551d240405300380010030110603551d20040a300830060604551d200030260603551d2101\
        01ff041c301a3018060a60864801650302013001060a60864801650302013002300d06092a864886f70d01010b050003820101002223b25b8c34b3b1\
        a30b9d401eb5867e1dd8084ba521b36e0a94d0f13ba7febaeb0e3d4eb27ae971ae22ad1cfb3fd7b65f2674643f973d90099a86357d2b6f935d8cc575\
        30d26d11a8a279df3d788f6c2c1c1bbeed1c1405de5ba1188f2442690c21f3f927dcafdb5afaf54e78fd4a605fc8668fa13643a50eb4ac4da6ac32f4\
        09b2869e9e07fe3218b479c8b6e45ef844cebe44a2174a865f7f3692a2011ca8e2eb14c5ec734742bf82f3a3b3754d217df6c27f7f20b772f05189fc\
        30e29d227b7550498ac06f16d64a9fdd8fc86868617c134437cc8d68914dafe0638f46e54a4baab6de778f11e35eb67d34f56613a03b200231f1abff\
        bbb05473c1fb00b1
        """,
        "InvalidPolicyMappingTest10EE": """
        308203a63082028ea003020102020101300d06092a864886f70d01010b0500305b310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312b302906035504031322476f6f642073756243412050616e79506f6c696379204d617070696e6720\
        31746f32301e170d3130303130313038333030305a170d3330313233313038333030305a3065310b3009060355040613025553311f301d060355040a\
        131654657374204365727469666963617465732032303131313530330603550403132c496e76616c696420506f6c696379204d617070696e67204545\
        2043657274696669636174652054657374313030820122300d06092a864886f70d01010105000382010f003082010a0282010100a818aecd9ba76ac3\
        a53e995dce0f801623315f961e34aa19482b00f751eb65030a1ab3347ac4d4fc342e0876228598f8cee9a061a9d86b25f69b98c019d7a15889e1d703\
        dc41f02461b416f9561a9bca6d5de5d4001dedc1091e892f4bbda199ae58547db490f7dd17729ddf85993594d8d782f493e87f08e7c1b8bf4441fab8\
        eeb99202258bcb52bee1f0458e0736168f941b7edba52c6366a4d5b7474f987cda253e45b7d59f125c7d18340f97cb4c112e606d8d9ab26b9b3e4eaa\
        1661ba7b2d613394e7e04be8a2ec601c41002aa7a8ea36553db5600e02fabca88c6e60d452f07eba347e762baf9a9d8b1f1ad5c75b366d7903f6691a\
        978d4ec4fcbdfdcd0203010001a36b3069301f0603551d230418301680145b737999e3ae06d38aa6334e1478e4a01db1e4c9301d0603551d0e041604\
        14f1bffee8dde887a1ce387782362104501e7d1d24300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a6086480165030201\
        3001300d06092a864886f70d01010b05000382010100af7a9725e263ce736949ffed879f61bf26edfd12f888211628aaf2d6e2b72b9d2a1bcc9676ba\
        d02fe8b3ec763b9321cbce28901dcc05c8e0869f7f365d96527c98c8ef818c2783939d71c8014db5797956412c6b4dbdbdf30a31658ecb9d5e8189d5\
        cc4ad899eb9de07e6938507bfb1ff9e6131b311aeceb0c367aab6e33e8b5e2260a2cd68c30800c24a323194bb6d02a0d9c4798cff94b0ad703dfefea\
        94cac172733e1faeb6038e9ee8bfb943fa3b98cc90402bdc8cc288f747250fee6dee8ea903fae1bf4c12a58cff180706722b8003918cb8924e6631d2\
        c9c3084b3de7ac116fa3a26b179b586fe725e56d01502243b30963e17d305ac5ef6e57ce1b6d
        """,
        "ValidPolicyMappingTest11EE": """
        308203a43082028ca003020102020102300d06092a864886f70d01010b0500305b310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312b302906035504031322476f6f642073756243412050616e79506f6c696379204d617070696e6720\
        31746f32301e170d3130303130313038333030305a170d3330313233313038333030305a3063310b3009060355040613025553311f301d060355040a\
        131654657374204365727469666963617465732032303131313330310603550403132a56616c696420506f6c696379204d617070696e672045452043\
        657274696669636174652054657374313130820122300d06092a864886f70d01010105000382010f003082010a0282010100bed5df9d8414c3af4864\
        4069a3377e66d448d24a9ea495c8a8d34edb52dd5710316b9a570ba94697c21ee1d8b966b9096cf9383e74ba6224d912fab16a862318ffc8ee674709\
        f244f3cc3ded176367e828edf7ae37300160a49852da6d35ffa8dfe0149b2c8cb86d90a97acfb75fadd83e7ec7932a4d87fa6b683767b0197a15574c\
        545812545fc8ba02f83901ddb031854e5c4b6ec95c28f74618a9cc59157533b4a8729d6c6b178d21273b3b43f13771d9731b61c5c990230eb2602450\
        b063369db9b792abe354328fe00d30c62aec3f8e1b22e3be5e99674888df9450c3626c077701d1423df063d6c1066a7872308d91c09a9f236ea6eede\
        aef45fc504f70203010001a36b3069301f0603551d230418301680145b737999e3ae06d38aa6334e1478e4a01db1e4c9301d0603551d0e0416041437\
        fe0a104f79d771d2e3f5bb20b34c2ccf227daa300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013002\
        300d06092a864886f70d01010b05000382010100aa4975e26bc0bd08a2bbe86e2048a997ad62d1549fee13aa176042a219158a9f2dec2a3d6c69d485\
        33893639f5ee60261452fb3e91902e94e794674da887a58e118f68e181f9d3c248e63c85782cce6d062a2f81bce0dc900b3f7a4de75c93ae1152f72e\
        3f0e81ab2ae932a550b250ab24663f3beda36799168b7a5177bdabfb3ffa7bb3af4bf37c17955153bf7b037bd3c1b6ccd6d8c1973d275727b313dadd\
        a3cd713faf2378a467bde417b27d5119448c2e74fabc96d328653cd180ff97a7498014b9aa180661893867126e1c192805f787b8cd0d7306477ea628\
        c1c70db9beeaf31d5f88da23968d932c219c8e46b5b3a442427b9c3d581fc70ab50fc942
        """,
        "ValidPolicyMappingTest12EE": """
        308205373082041fa003020102020102300d06092a864886f70d01010b0500304c310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311c301a06035504031313503132204d617070696e672031746f33204341301e170d31303031303130\
        38333030305a170d3330313233313038333030305a3063310b3009060355040613025553311f301d060355040a131654657374204365727469666963\
        617465732032303131313330310603550403132a56616c696420506f6c696379204d617070696e672045452043657274696669636174652054657374\
        313230820122300d06092a864886f70d01010105000382010f003082010a0282010100ac47eba6dac676610d4f2433313d172caf4fcedaddf80c95d7\
        bcfb8e27075d0313e8cbcf7f011c30613900f4f5edf4a80aa6e8bfcb8cc528c11b03ef076d92d00f3c312312ed2fcb3111aad72dfbda0a79910e5c3f\
        816d289c085d7dc7f17eb9a55f673621a3ee944cd4d78c440e09c117e7365e09910d165c05356badd7077fbfe9be7614f837b7d824f30492e8c774c0\
        00b46f7a815a1c4048efdffd0442da451f9aafaa22281c856b758c33cbeccc8afad290b54b6d95ea4abd333d44129668e91c9fab3cdb2275d0606d1f\
        e8f4b4b33e650cf1f10643498752e622e6c9e53e3f5b3f9e0da1e451856d8f8a3c6f926f69bda46ce8b2f3d139b2539fc6c1b10203010001a382020b\
        30820207301f0603551d23041830168014fcf48d613332807c7d3587de5f52fb69f11dc112301d0603551d0e041604141fd503b6f1a748696bd7d539\
        a8608ee34416e10f300e0603551d0f0101ff0404030204f0308201b30603551d20048201aa308201a63081d8060a608648016503020130033081c930\
        81c606082b060105050702023081b91a81b671373a202054686973206973207468652075736572206e6f746963652066726f6d207175616c69666965\
        722037206173736f6369617465642077697468204e4953542d746573742d706f6c6963792d332e2020546869732075736572206e6f74696365207368\
        6f756c6420626520646973706c61796564207768656e20204e4953542d746573742d706f6c6963792d3120697320696e2074686520757365722d636f\
        6e73747261696e65642d706f6c6963792d7365743081c80604551d20003081bf3081bc06082b060105050702023081af1a81ac71383a202054686973\
        206973207468652075736572206e6f746963652066726f6d207175616c69666965722038206173736f636961746564207769746820616e79506f6c69\
        63792e2020546869732075736572206e6f746963652073686f756c6420626520646973706c61796564207768656e204e4953542d746573742d706f6c\
        6963792d3220697320696e2074686520757365722d636f6e73747261696e65642d706f6c6963792d736574300d06092a864886f70d01010b05000382\
        0101007e052602f73c2d5dfef65d0313c3e9b4bf4be37fe86dd99849684c2bcb96ef23e7380cae9ed64a213fecb2ef6848714bf5d04fe47027256b25\
        1c9aa298d64019a9de926b34b97922a8138810fe9a31c9d129def7e028226709e9705ce33dc545c929819aef7f32d3ce197778b7a9fc46b39ec1ef66\
        d07122d1ce7f1737665f3e0ab48ad3c5149e075306b657b9933f64b3826fed8572aa0eb6bda8314b160860841a8584c67b78a50d499d87dc2cd11989\
        829ecf4d0fe0579a94c1f59fbffb4c5a1354c80ffd6dd0aa97cef284d4f1a244dd926899378664c18834368e76162b9efb29b1c2f17947a3f7e9f0c4\
        3f4a61ca387aaafe8d631b1d5f077dec07d2f6
        """,
        "P1anyPolicyMapping1to2CACert": """
        3082052d30820415a003020102020136300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3054310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131312430220603550403131b5031616e79506f6c696379204d617070696e672031746f3220434130820122300d06092a864886f70d010101050003\
        82010f003082010a0282010100dcdbff1ee0f5f6146491cb6b015de5d5dd693779408e9bdfde0517e7af03cfa596c025afd06ac187b5dfd898f7e460\
        4ebae88bc29115e65a5e775805800d53e7ef84ba85580cf74cad275bea2da5fe5b262099dbbb25a4524420d82ba4b42910db75d9856443ad1a94622b\
        bd82318d990eae16e0c07a93c7131cf7c36a75ff4f5e6698e6a6a2f9d590ed131ec279285fa6f1d539a0417393d7baa56ce7f2b809d8335a1a6d7d7e\
        f3a5c4c3b5baf62e826fcff3fd5902eaa7916d5d4f9aede5551b2889d6301acd9cc00c8c3b3cf83294df9529376f9eb0d0c6e61e1c9f96bfbf779ca9\
        98d024139753aaed1fe0664400215b03400fd6a49bb60986eaf73583910203010001a382021730820213301f0603551d23041830168014e47d5fd15c\
        9586082c05aebe75b665a7d95da866301d0603551d0e041604141f022828328e4a84f8b88b41f15d7be825526b86300e0603551d0f0101ff04040302\
        0106300f0603551d130101ff040530030101ff300c0603551d2404053003800100308201780603551d200482016f3082016b3081b9060a6086480165\
        03020130013081aa3081a706082b0601050507020230819a1a819771393a202054686973206973207468652075736572206e6f746963652066726f6d\
        207175616c69666965722039206173736f6369617465642077697468204e4953542d746573742d706f6c6963792d312e202054686973207573657220\
        6e6f746963652073686f756c6420626520646973706c6179656420666f722056616c696420506f6c696379204d617070696e67205465737431333081\
        ac0604551d20003081a33081a006082b060105050702023081931a81907131303a202054686973206973207468652075736572206e6f746963652066\
        726f6d207175616c6966696572203130206173736f636961746564207769746820616e79506f6c6963792e2020546869732075736572206e6f746963\
        652073686f756c6420626520646973706c6179656420666f722056616c696420506f6c696379204d617070696e672054657374313430260603551d21\
        0101ff041c301a3018060a60864801650302013001060a60864801650302013002300d06092a864886f70d01010b0500038201010009e33b32f6a2f5\
        d0e272fd5464d4d039c3ed27703d643973b42367074aa03ac2d43a236dc93d1813bad0dfbd1ea4b6f74145f91e0b06073d51c7c7dcebbdf9e4d8c200\
        7dd0dea3ddc8540a8912e9a82c8a22f971145a9447d4c8896e5ef80a7748a5d73b1bc1f838e6a0a8ccf5a765ec6782bc46917f1f4594606bd6b17ee0\
        efc12312b683d03f4fc56af535aee47e71e8631aea77f7e6458b670b0b76ea33bc0350c75e0ad67ab13f7e75254f1339b471cdd4e30e96080e8a6846\
        bc9da99f4e4175722156d99609d168ebea53732598326d88bceaf311a42d9c67f765e7e994e6de0a89a1375416e730ed2e7cce847507735b7875e440\
        20dd73844f2fa58b06
        """,
        "ValidPolicyMappingTest13EE": """
        3082039d30820285a003020102020101300d06092a864886f70d01010b05003054310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312430220603550403131b5031616e79506f6c696379204d617070696e672031746f32204341301e17\
        0d3130303130313038333030305a170d3330313233313038333030305a3063310b3009060355040613025553311f301d060355040a13165465737420\
        4365727469666963617465732032303131313330310603550403132a56616c696420506f6c696379204d617070696e67204545204365727469666963\
        6174652054657374313330820122300d06092a864886f70d01010105000382010f003082010a0282010100b9e9b3fd66dd568eb96254b333a9f80996\
        9d3448c097b7c915d0ff2b2f3642ec6e6a6a8679aba7120c8e672db55882c4d8fa050f32023540b6755200340188f3f4113112fb73445bcfd5821a98\
        cc6249f47d4ec5a9e4b3511ff26239f2e426f445a4a9327f07e523c60a822a41e19a48a4a554ff4aea5d3c02e1811c3872d6b8a28b90e758eaa16e2b\
        0c9ad184c7653c9e556a2bbd9b537dbcf2b7148287310195dedd71f2effc4f8c6c79de99ca753ed39cd3c27ccd97d9aede65fad257d190b79251e31a\
        a77d7105a8af2c13f2101d38773cc641a5dd8413793da25fc3df3ec4b8ed2b5f0bdbafa3a927f604f7d45438ad6c24311f22ef49658deaa9ed55a502\
        03010001a36b3069301f0603551d230418301680141f022828328e4a84f8b88b41f15d7be825526b86301d0603551d0e041604143c401243cfe90aec\
        95a27119a20371dda66c7d50300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013002300d06092a8648\
        86f70d01010b050003820101004aeda9b7ee7c5944cb0e8cf6f5a57e254308e3608a63f17ed075e623d97b4ccbfe456c524e9445dd6b71022d54a05a\
        39116ac4aa7e55183791877380c51e449076e36cde77e42bc9095922868b9a9f4918dfebcf83f5801cc860d993cbfa7090aab391441bcc85a57ffd00\
        d700a923d2c0c604f54d127980b17caf50eb014cc1f06c07fef4f3364bcf8b65459e0fb885776ce35828737178f66ee59ec283f5b31510a0f00ee81c\
        1f1dd57de4d3e2520218bbc82cd2e4a799e8331487b6757a37f999be70071dfdee13f3e45c389bb89926dcbb1c686f390347d0b62075518ce6fc8155\
        156e0ad0d4c7792d14cf2cd95078e4cf1216dac373886ce58e96fcf80b
        """,
        "ValidPolicyMappingTest14EE": """
        3082039d30820285a003020102020102300d06092a864886f70d01010b05003054310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312430220603550403131b5031616e79506f6c696379204d617070696e672031746f32204341301e17\
        0d3130303130313038333030305a170d3330313233313038333030305a3063310b3009060355040613025553311f301d060355040a13165465737420\
        4365727469666963617465732032303131313330310603550403132a56616c696420506f6c696379204d617070696e67204545204365727469666963\
        6174652054657374313430820122300d06092a864886f70d01010105000382010f003082010a0282010100d2695c14c0dc48ec08cf54028378229ab0\
        3308848958a75207b2ce7c7c34d323024aec7d2632306b9c873ed3cbf9e86dc76751d9d9e7452874fad50aecbf0b2a7ff2faec78b10495cda20ac5e2\
        7c660648dab1c3bf74ea5dab54ebd73d0a1c73439ae9e4cc3de1d0fff0a70b7576d3d804475e97276bbf710b210b91dceb2f259c67f926c31f712b8f\
        9fd42e5a7b09b7af18125386cbd50a98ae9f6d81d4287da5c0a4461ef094e94c978131a769fe7462ef97d913deec5eed05661a9e04fe5ba26c801cee\
        48834e8932a3a000f82b2b129fe8e014c70a43ac0b84595bea6c8814e5f973ddea276cf4a4d09d0622acc2907093143504ce06bba398d04136846902\
        03010001a36b3069301f0603551d230418301680141f022828328e4a84f8b88b41f15d7be825526b86301d0603551d0e04160414fedb68cac233de3d\
        103b403ce218dd0cf8a0b1ae300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013001300d06092a8648\
        86f70d01010b05000382010100adf8eec8ae6fd8bfccb551ad992107fc5239a3a937f45ecaf0d9b207dd8fda32307b01d49e93a15895c2bc7c01fdbe\
        5786be6a3a696c7dc52bc8eadfc150894a95c0d4f637d30152e04404876aef86efb63eec6958e9b815b23eec55d0c32a5f5ccb967e69eca0353353cd\
        4f8b81fa0e43d5ad0c3fa23ca0f09288563ab39703cb347ebcf397bdfeff457c22f2b9d3ee15e0494d4a4b98270ede2a452fa3fde4180d01599e41f7\
        58875bcaea539a914b92a0082f816e35f04ec042568a363896fc044f6488b073cb2e0b6583a973c98f8b9a52740017852f18028cf20d38a8fbc9a7ef\
        41ad86ea4680a77e1753532c0b46d9fc60ebbc0c1ec0f810339e23ee53
        """,
        "inhibitPolicyMapping0CACert": """
        308203a33082028ba003020102020137300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3051310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        31313121301f06035504031318696e6869626974506f6c6963794d617070696e673020434130820122300d06092a864886f70d01010105000382010f\
        003082010a0282010100db7b9cc304d0dddf79f17d905b61cc023c0b8634525ddee1a19a98fc5f1b34a829580a2045e5c8a6f019a06995c8da3a3431\
        97a30eef8a53cc470e5031ec8647f5b8b261f0ae76a490dec37e82dcaad9ddc30008aaf32e0bf08a0c5c1d3585bfb45ecb49fbe93ba9bc0f0718097a\
        eb76a1d9022df08d6b0aa9a9ffbadac6a4316c12450b64e2a49f1766b1f320f9f390ffd18d58071fedaf831ca9421fbf233c3d13d30e2e7917294504\
        e71eab087bdbcf60872772f641796a699273ee1a8a2050129da63714f2b03fe714fdb9882089970938f3631e61893d2b8b10ff6d46fea5791c664179\
        593659d0c5385722d84c012705e8a25f6f3c69a0d5e2f5258bf30203010001a3819130818e301f0603551d23041830168014e47d5fd15c9586082c05\
        aebe75b665a7d95da866301d0603551d0e0416041458372607918460aceef6403ea52bfcff971d9ddb300e0603551d0f0101ff040403020106301706\
        03551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff30120603551d240101ff0408300680010081010030\
        0d06092a864886f70d01010b050003820101005cc4933286e8883c15b679a862ffdd46b9aa26c3e8acbcf23b64bbbb36646eaf43f182ff9400716b16\
        42dcfb6a3c734ea67c7df5d216c9b29cb8948e6b4f6e9bee2a6819a649578bff1d5a6cb60ccc7106a39b9ce90048bd14c1ba6fd2131344d41991868d\
        44a7771b499225d2c247566e98341fc58b52481e48ef4d2b2d936ac4b805f977a64cda8a350c5c56f0053a32777eee9ad6544faf56a1bf23e03df506\
        ba0113328310f7972a334023e59a34651510b174b45c2b550f9643e131e53d675471429a1751f6bd5be27495fc746579780d46909dd515bdb20266c4\
        1f18337ebe98803e238e001c92c4460c2ee33b8784b1961a9e64ea9d7751ef104537ac
        """,
        "inhibitPolicyMapping0subCACert": """
        308203c6308202aea003020102020101300d06092a864886f70d01010b05003051310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313121301f06035504031318696e6869626974506f6c6963794d617070696e6730204341301e170d3130\
        303130313038333030305a170d3330313233313038333030305a3054310b3009060355040613025553311f301d060355040a13165465737420436572\
        7469666963617465732032303131312430220603550403131b696e6869626974506f6c6963794d617070696e673020737562434130820122300d0609\
        2a864886f70d01010105000382010f003082010a0282010100ec71fdf2b41a2696bda79b4af0beb51ffae683b1b4e0748b6ae508783ef80196d223df\
        5eba09a5bcbfbea125bd5199f7f2f8642e0449f90a95c3fdf44e63ab1345ab13668d76e9c92043bac27b70620af90a9ddad91f5cf904d0ebff5ea418\
        6b6857aaf6466f03f25d38e48ed68bee4ff1278daf278bd85720774ca1d69e6ed52b7d3b3fa47be12be52de4ea71b358f14b6367bcbcf267ee7d600a\
        7336c3abed0108ca6315a5338768096e9ed7657aec0eadcd750e8a4ac894e1828393624ab4f66e2f19475e5dc310b2b371d4ee8a91ad6f1bd385e381\
        5547c92a8db88410d64abcbb7a308ac0d6f13305c6a2f458f451fc88734a8c479f73b5b9778e37ad050203010001a381a53081a2301f0603551d2304\
        183016801458372607918460aceef6403ea52bfcff971d9ddb301d0603551d0e04160414ffb47362528d5c963a5a90ae1abcb83c7981631e300e0603\
        551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff30260603551d\
        210101ff041c301a3018060a60864801650302013001060a60864801650302013002300d06092a864886f70d01010b05000382010100be64c744ca45\
        5e09f9aebb1c5a319bce88c2cf2f29eacd9f1f50f4d942ea109b495c56ecfd421507265a314facf60d72473e8db2b05860979429cd25e0e65e3a633a\
        ac7797543dca5014dbd5dbd96dcdb66382f3cd169cbfca7a5c5fa3b624c8ee19e4bfeec80262b5cbd20e20c581d26293fee470cc59f9186f24632210\
        b8b1adff1078e3a9c72f933493a92cb73fda029900e40eb62d466cf3701c17fa7e34ad9b636ac616b6dfa11b7117238aadff1bc1cd46987763fca790\
        4f78b0268f62958384098fb40e62fc49b45e476a04e8a337636153715bb668187692a885454fc352edd0b28f6143af7ddb429dcac163d88e264d1581\
        4a7d1c0371aa24ee785a
        """,
        "InvalidinhibitPolicyMappingTest1EE": """
        308203b23082029aa003020102020101300d06092a864886f70d01010b05003054310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312430220603550403131b696e6869626974506f6c6963794d617070696e6730207375624341301e17\
        0d3130303130313038333030305a170d3330313233313038333030305a306a310b3009060355040613025553311f301d060355040a13165465737420\
        4365727469666963617465732032303131313a303806035504031331496e76616c696420696e6869626974506f6c6963794d617070696e6720454520\
        436572746966696361746520546573743130820122300d06092a864886f70d01010105000382010f003082010a0282010100cdd08691b395b61ae23e\
        450a004cb9dfab6baeb7adac8eb047a579beff40e480db8cfdd7e81ac6032f004a7c69f7aa0a00a3a8e2ea4858ac2b51ffe48a22ead2f33b87f88fdc\
        61e891675d886e0fd46bcff12916e1ffb9ddffcd12043880f42c5b2279ee88ffa81d748b7f8d084daf1a1427eb94f6a1ef55c593927b2c158aac680d\
        990a00db79b4b4fd51f105923afbe5c4455e4066b30ddff681096be6dfdc99bbf31934bb6de8878eafa0bb37a8684449d68625769be4f6161fd88b06\
        f8c69523234b8fddf98e8a4b564006e59b75cd57d8792826f11c5b6b7f92d8e70298794038cdd7054c4151524df56b023e42d7c3e0e4d12006c3ccc3\
        41787d6baf8d0203010001a3793077301f0603551d23041830168014ffb47362528d5c963a5a90ae1abcb83c7981631e301d0603551d0e0416041446\
        9e821533d6552a642c6619a1870b10a687bc55300e0603551d0f0101ff0404030204f030250603551d20041e301c300c060a60864801650302013001\
        300c060a60864801650302013002300d06092a864886f70d01010b0500038201010086136eae0d2ddd3e2c87e4de9a6c744ccecf92ce34505ce78c34\
        b21dfceb27150b9481817c626d80f2d28376dfc966668023bf1e935a001e54c3fb4d1c0fca332b3968af616376c01432f3013883e068fcda0b073007\
        9bdc9a5947882c41bbc439bd429923f35026ff68c326fe114c790faa10bdd136e1fe3f488ad92855fb51425c6c5f1d0dc49a12b1f8c3a06e3ed0b44c\
        e5e9581df04895d94760b4223dc238cf8616e4582d22cf2659303355db9c93b2ffb6d5b4d14058c968de93c1c4e9e0e44c916f1c57f0390f37d8cea2\
        9f204bac5881d250fac3fa87c1e9034d7a917a5aff76d26f1b42e91eaf3f74465e69c85a281926d682682ca0110059195ad1
        """,
        "inhibitPolicyMapping1P12CACert": """
        308203b53082029da003020102020138300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3055310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131312530230603550403131c696e6869626974506f6c6963794d617070696e67312050313220434130820122300d06092a864886f70d0101010500\
        0382010f003082010a0282010100f5239cf171e319a2b1b28e0d702286bc6df19e4f5a9f1d8ac455f603ac7c2e8399384b5730ce513e4b6fb56b88b3\
        00b0c6abd0304609a7bb77beb03d03f83d2337674a40df710a11febbf20023932d6f0ee176cdb21d4f7472a3456e4124e49caf05d18bbc967805573f\
        56e25ac5d0c8877c540039e9936c178cf1894a89784a375ca5bee6e3f61a0e5d1d01cfabdebe54d56cf904da88d00dc9bdeccf2714d89c140dd09bc4\
        92e48e8344df980505a84a81a3f982cf5fe1f4bc9ccf4ab0a8e5a0c9542fbdf2290f962d645d417a4f4921295ebb6a446a2464ba55422bd4cfdba5a1\
        65213fbc90219db5f9d949e9cff2a9de3954c14fc30db33b296f5b44280d0203010001a3819f30819c301f0603551d23041830168014e47d5fd15c95\
        86082c05aebe75b665a7d95da866301d0603551d0e041604144d677e8ddd3919afe826de0e013478b17510daa4300e0603551d0f0101ff0404030201\
        06300f0603551d130101ff040530030101ff30120603551d240101ff0408300680010081010130250603551d20041e301c300c060a60864801650302\
        013001300c060a60864801650302013002300d06092a864886f70d01010b050003820101002b323598e01d9b2464747508b7ca2bf372ff1611a3c967\
        35a4b33c614472696d8245050042a68e7cc84ce220d64c8f78e87d0552dbb63cee5d527cdfed98d4c073a834e6ac616017ad8f4405ca907e784324f4\
        d313f44db98c43b0c421101fe036a6fa64fcb5ecc16c982bf738d24d0761d91d09c5e23d2781a004cb80493305ecd0c3b65ef669d468f71cc9bbd145\
        b9c48a52c4e46239b69ae512b5f647d142c9a03126d0c949084656ba48f8f493b39ef5605ad51a1efe74fe8441d82825f7834872cf6502c72d03f730\
        e22da942179d7bde1252314aa5ae59790590f2b57d3295c5119f6a4617a427e7247ea4af3d651c6485b8c2f7b5e84fe147cdc5adee
        """,
        "inhibitPolicyMapping1P12subCACert": """
        308203f6308202dea003020102020101300d06092a864886f70d01010b05003055310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312530230603550403131c696e6869626974506f6c6963794d617070696e673120503132204341301e\
        170d3130303130313038333030305a170d3330313233313038333030305a3058310b3009060355040613025553311f301d060355040a131654657374\
        204365727469666963617465732032303131312830260603550403131f696e6869626974506f6c6963794d617070696e673120503132207375624341\
        30820122300d06092a864886f70d01010105000382010f003082010a0282010100eff42b957070047d20a6cf21aae6394cf4b73e5de7229222facb61\
        e087a5c104a864769e8032b5a967674d08effe5279f7a2774d71a7cea36ebc675dce7623fc647bd512c357bf1eba85ddc3654a15f13a5300bc47ba8f\
        bc0fb5566906c18e2df7702f95632f64da1ebf3f5b9d6bc27280724601438a7a3b2531f3f6bab1780ba67f5854e179f0317a9baff6a6fc8349adb192\
        2ea5856b0685d986709ef09be3fca47a62b261fec249a43ce56b2e00cc1453651d495aac5b69f8013a98416b3529438e605315547059bb8bf8e10e0b\
        05893c7c16b5e65cb82e88897aa8caa6db6df28c8d92d08487137f8fee731ca808558298cddd25cfabb48ac46b89f79e6d0203010001a381cd3081ca\
        301f0603551d230418301680144d677e8ddd3919afe826de0e013478b17510daa4301d0603551d0e04160414aa26941d640f7e05bc5d608d0757fc70\
        95666ce7300e0603551d0f0101ff040403020106300f0603551d130101ff040530030101ff30250603551d20041e301c300c060a6086480165030201\
        3001300c060a6086480165030201300230400603551d210101ff043630343018060a60864801650302013001060a608648016503020130033018060a\
        60864801650302013002060a60864801650302013004300d06092a864886f70d01010b050003820101006982ed06f1e39df985274257664f78e3d77e\
        7e317e37e8f3d318019fef237880d427061dd4a0488e131ddff20b9e7456c2df293705c51de06cec612816ea859b271577e68ffb528eea7a22b70536\
        a2cf21d72173bd380960dfcc51a4d852a4118b0608cb73a565742160709fd7eeea8df364437caa63d602877ad10cc96256d7c00a457ce388a34cec94\
        5cffd15efa58908ccc5b48dbac5b48a39a49ebc11fa495780c0eb203dada040caec535f14ad9e47f3c2d7b8a53c178af2f3a7fe660defa6c815c0cef\
        ed64e1b0fa71b9ce322fe288b593d2ec779bc0e4aa0d1b8e3321a2e42aa7ef3aaebe98537e2fe9a0942299a9810ab7d20c9eb6bf7fc2be210064
        """,
        "ValidinhibitPolicyMappingTest2EE": """
        308203a63082028ea003020102020101300d06092a864886f70d01010b05003058310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312830260603550403131f696e6869626974506f6c6963794d617070696e6731205031322073756243\
        41301e170d3130303130313038333030305a170d3330313233313038333030305a3068310b3009060355040613025553311f301d060355040a131654\
        657374204365727469666963617465732032303131313830360603550403132f56616c696420696e6869626974506f6c6963794d617070696e672045\
        4520436572746966696361746520546573743230820122300d06092a864886f70d01010105000382010f003082010a0282010100f0d1368723329a89\
        4bc5d7127d8a798fd2ee25cbf2d35ad6c4bc5f5ba604a052a2d7cab9d05995015749eb04142d2883566cd2cc844cd9140355a2fb472cfaad81d1d350\
        4b7a04cee3213074568e3e7a42d0624c51b052ceaa465887249f800267303a8323b03eb8305c4e3edc00a3bd62d4b00f6c35e3f5f6523e6422ac8f67\
        b4e69f4f446b643550c21d204a1e9a092021fc186df018136995b830dfdb8bf72abf9bfc6e716e57404e8021373b47eb16ec229d21b577af593871ca\
        a9567f7d17ca365c5f9525345dc6edc9b61582cc80a112fd5aae26dd12ac6ed0decaa2dae5215329108c470e1908423117538c69e161edeb5e7defbb\
        cc3456dbb97eda390203010001a36b3069301f0603551d23041830168014aa26941d640f7e05bc5d608d0757fc7095666ce7301d0603551d0e041604\
        14ff736a4360d31bb4b94616bbaad4af0572c494d9300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a6086480165030201\
        3003300d06092a864886f70d01010b05000382010100369e964c23590aedae6ca8b113aad68d9c341da995d5a92377214ff737727f08a4040c30d1c9\
        0a1f7889dcbac7f6f33bb47665794be550873c99730e90a510ebfc64679bba9377f8013bdc2cdac6ac6bc63d7188e5658398a694852dee82232626e9\
        2c35521fb6763dc63d60afbf03ab9a5f5925978a0cb422e6a05f286c5569eda963d07ce9b95a557c4ab72347512c62c90ae3a0d300a8c8bb6357e606\
        a7eb975f161605973709bc44d6c549d20f03d4960b8f97aabb28f7366a65a3a4f573a8b4db3e0b0ed97cd6e9a0432787d493e28cb1f4f781b5da2e4b\
        e7441ebeda90ea27e61478cfdb898767f6f405ab600daa74832f89398acf8f4a29e47ae753b0
        """,
        "inhibitPolicyMapping1P12subsubCACert": """
        308203e2308202caa003020102020102300d06092a864886f70d01010b05003058310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312830260603550403131f696e6869626974506f6c6963794d617070696e6731205031322073756243\
        41301e170d3130303130313038333030305a170d3330313233313038333030305a305b310b3009060355040613025553311f301d060355040a131654\
        657374204365727469666963617465732032303131312b302906035504031322696e6869626974506f6c6963794d617070696e673120503132207375\
        62737562434130820122300d06092a864886f70d01010105000382010f003082010a0282010100e3544166c55266dc396f5dc794c86fc26c1de8a1bf\
        bc39db7999f114c3af504f13ef90f3ff53f44824a48b1d53f86d4575a9ceba9c7e36fd97faaa34c4757fb5d99ed15d4011bc7745bb787c524cf0e65e\
        77f629a11887ae5ff2a237ac459bf4864d063b894e060c47a2e2a3d2f5db4c83858ffde80f5abcf46554a644a14d43114332fae0d2a1aa23cfda1910\
        20fd0ede1791f3d9ea820335ff5a320bd12edd286f714b5d34b0f531574fc48409df2b42f71ea2e70149572145fc7ed8b9110a0f3797b784dbd044ab\
        2eaefda431533a253ae1abb6f0297128d80e64c4e7faf28ab8a77139daa46d09fc8d0cb0b356233cfa22956c680b468112fdf6ae7a875d0203010001\
        a381b33081b0301f0603551d23041830168014aa26941d640f7e05bc5d608d0757fc7095666ce7301d0603551d0e04160414d7805c138b8e4176ba0a\
        b57371e8a34080740ed1300e0603551d0f0101ff040403020106300f0603551d130101ff040530030101ff30250603551d20041e301c300c060a6086\
        4801650302013003300c060a6086480165030201300430260603551d210101ff041c301a3018060a60864801650302013003060a6086480165030201\
        3005300d06092a864886f70d01010b050003820101005326cfc281e5caf8d038a6434d3a93eaa3307de48d13b054c7c608543a74141ac0d9590d3c3e\
        d504c573c0181fb9011466345298c564e54172b696f859951447a418dedae0443d1aac5fffec605126d01783e91fa1bb8ea08f3c9866657ee2d41c84\
        c74fc50fefb640077a68e113386b21a79a3b772e521d2bc2056c266fa5d370fd7e809820bd575016945276dea5fbbfb762f7923a185fc3ecfe2ef2d6\
        c23a8086e05dbef38df6aa9cb964e48fb535c2cce5e50a9b3c971bbc344b12421c7270e75430519bcad8e653794bc1b69ce0d54171bee7cff49f2b4b\
        eb2884dbac5c86698511657323059f0946c1b4e3386d8b46823d8eb373bc451073369ad912d1
        """,
        "InvalidinhibitPolicyMappingTest3EE": """
        308203ab30820293a003020102020101300d06092a864886f70d01010b0500305b310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312b302906035504031322696e6869626974506f6c6963794d617070696e6731205031322073756273\
        75624341301e170d3130303130313038333030305a170d3330313233313038333030305a306a310b3009060355040613025553311f301d060355040a\
        131654657374204365727469666963617465732032303131313a303806035504031331496e76616c696420696e6869626974506f6c6963794d617070\
        696e6720454520436572746966696361746520546573743330820122300d06092a864886f70d01010105000382010f003082010a0282010100bf9d90\
        610d4159412bb2b8b7e3a7ee7448a171a40d20d794d7a59fb05bd2611ff7a2ebf7bb622e90af419e017755a856ee8c81797c319a3fe2015da38a64ff\
        162d60da1eb7f55dde1e7f2639ae5ff71cd16e750393bbf31ea231f1462ea75ccf72ea7882b938e01ae4632268137538091c43401d95c3a94d57aa2c\
        77e32e372c641592e73a27b91dc9775285d61b895ce6708de62371c646a8a0a2a59ce878511d197758d487e0153f6ce4ce3c373ad111f0f20b9777ef\
        f6137fa9cc16fb405201e9864090d5e4d77b0f97c2349cdb6d71d3a00de4fc1a7717706a784e3921d16fe2f6ab8548dcf695c09a7a3c63d4d7b7a400\
        33988de54689bce2d31e4aaa530203010001a36b3069301f0603551d23041830168014d7805c138b8e4176ba0ab57371e8a34080740ed1301d060355\
        1d0e041604147dd70a88f109573fb70964ba54c1019be3398c22300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a608648\
        01650302013005300d06092a864886f70d01010b0500038201010054b56fde7df3484601ecfbdaeb4ee91b598e35f51d3ec4a42be17ed92037b520d6\
        bf7f6ff41b8555e8c9fd67098bc4bd3a3edd07817c1a46c7fcc82396bfd2196342da01b9cf5786fd76b966c558c53f0ca355d32b84bc4ca74f3d3d9f\
        bcbdeb1c5c1fb2f8636a66b8cdb07dfdc1b81d5d2b446399225d83af80f07dd2b156596ea45f2cc96c137f334e3e2c1b055191543a956a9434b3faa3\
        324c0a626563d04fb1715a610668c6e5fe0a2f30777d388b6101e9e9efe10fa7ea0f2df882724a9ef21d2293d2de6089df68d4becd34822841517cad\
        be617d9839adc780f482bfc81d6d3ac99f1b5c665acb7e61faeffedf6422f2bb3a139a7dc598ea864ef2cc
        """,
        "ValidinhibitPolicyMappingTest4EE": """
        308203a930820291a003020102020102300d06092a864886f70d01010b0500305b310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312b302906035504031322696e6869626974506f6c6963794d617070696e6731205031322073756273\
        75624341301e170d3130303130313038333030305a170d3330313233313038333030305a3068310b3009060355040613025553311f301d060355040a\
        131654657374204365727469666963617465732032303131313830360603550403132f56616c696420696e6869626974506f6c6963794d617070696e\
        6720454520436572746966696361746520546573743430820122300d06092a864886f70d01010105000382010f003082010a0282010100a60beb6cae\
        efe7d26339a3d27df0eae1a38f3bfad88415fc22fd0440958e892314dc54fad7e6dcc93b0dbec9c671cc10a47c8d8e0abd19ac68d4947bfde52b5546\
        e0014dcdc898c3878384e38baf92a4c7a104de76e258b887784ec20d17baf24c2245fef52b8b14b91b4714acd8abbf0ed4b6367db610a2e76755b32c\
        ec91a3d369d5a8103b33d89124abba57a47ff4475240423b4854043897279483a474bdd8e736102e65efa10db54400a96cf4ebb785452d0f64520755\
        230ac8743d6aba76e46cd4e26888cb732f1dba1281571d66db4305637875b9073b4ac39e744b425ff5c0e9ae065199c04f004188d78f9a125470ddcf\
        fb7e62f0605f8a7d0ae3b90203010001a36b3069301f0603551d23041830168014d7805c138b8e4176ba0ab57371e8a34080740ed1301d0603551d0e\
        04160414772f7a0c738602325171ea6973ab38c2d1a709a2300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a6086480165\
        0302013004300d06092a864886f70d01010b05000382010100b91de9a388e4b3856f8c6c60fe9d4897b50cd7e278453a8268c78e98578b3d555db6ae\
        d23d65a9cc4d8fb1a23844e11fa0bdae04350d0984b750d0ae3e1bc98827a0c39ae5f5302b9af7330fabfb648819bcb2c2fbba4b2d73749dce1b299c\
        86e21f55779a5e092efd485fffaf314a7f32c341d6f5210a7bc6435592930973cfaa72d615b0f8c630475f2c125e5465a212d1ba4f51a5aaead90d7c\
        41ab784ce7ff335163771ad3a0af874527cdc377bb70742983122f08aea6b21adcf688c9d1a251c6f64488cd56e3f4f09fc47ed6c756c4ac5e49f773\
        d129748c11c1558fc2a9629ce5787877b94bc7022d27ad24c956ecaec19e4491ed6358f2310f53fb55
        """,
        "inhibitPolicyMapping5CACert": """
        308203a33082028ba003020102020139300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3051310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        31313121301f06035504031318696e6869626974506f6c6963794d617070696e673520434130820122300d06092a864886f70d01010105000382010f\
        003082010a0282010100d6672431cf6069839619e36d7d9677c88339cc0fde1248ea7629a2c5f251d42c5e70360d0fdc8532f98c8d6c9ac3e05dd4b5\
        1feb39dc88b99f93e869a697477b91a60c9ff93f36a032f635c5a5521bcfc0f79efce6da9ae9bb55e5d88a4d48b69dea0d5e462509512e0a6ef09375\
        671f2ff028ef3d46e043181c5e91e1ded7d247e604cb0cdd37e09b291a9f94186ba179b06504b460c53e945faa6df7159dad0fa0d8e2b20f8b553fee\
        3afaec90e5626df6bbe3aaf81e8b98de0fe608154955bf3ee18a1b7b32bb8b1af216652988ed69f45f289d1b81edad3464186d2079d3ebcf90539d2f\
        88f580ce805cb0b3df9582d1e014c2949ebdc5a16535b1a1f8470203010001a3819130818e301f0603551d23041830168014e47d5fd15c9586082c05\
        aebe75b665a7d95da866301d0603551d0e04160414db8007b9622cc5c3fdf343e2665125bbdbf41ccd300e0603551d0f0101ff040403020106301706\
        03551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff30120603551d240101ff0408300680010081010530\
        0d06092a864886f70d01010b05000382010100202ed7393147bb050dbe1877b58c6363ee1ef8a201956462a97ffab4bd9d31c5c52b2d45b6826a250e\
        3618de0156d954636a95bbd6e7c5ba394faa5edbfcfb9539af326300031b2cc925b2b2678f2ca7b5ac5765eadb761d0f46922fe033f69809920831fd\
        a91eac278de21e9bc53b5e0240d5287db7d2d53608c3cbbe3501b3dd4c027e632b400a98fed78af2131d11dec3d5053044a0528bc89cb0f42201d955\
        07b242cd20126aa227fec0759c2c1efec60201477275f98e00c406c85ca649abd0abc587f509cb9f8f7fd322a7ac9c6055ec6ad9ae7a5c30e2427c4f\
        b15b9762bf2eb8d18f1f98fe5e5c27b16d9fb03a196b04e35ebe43092b419b1d2d9d02
        """,
        "inhibitPolicyMapping5subCACert": """
        308203af30820297a003020102020101300d06092a864886f70d01010b05003051310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313121301f06035504031318696e6869626974506f6c6963794d617070696e6735204341301e170d3130\
        303130313038333030305a170d3330313233313038333030305a3054310b3009060355040613025553311f301d060355040a13165465737420436572\
        7469666963617465732032303131312430220603550403131b696e6869626974506f6c6963794d617070696e673520737562434130820122300d0609\
        2a864886f70d01010105000382010f003082010a0282010100b58da15f4e07fb06a730804ca5212e2d75d1231956f1916ed12717f864c5a5259a2d1f\
        a0088ad5132051299d1cb62128ba207e3549661bd22eeb7e384084b4a653615d9190d566e2281c7e3b3c69586ea36cfd947660a88911a5bfd33d690b\
        e8880755f2e57b7e76fb34ec702e92564b02f49fe8df8ef2584e3a79fc72618486a9483c797aa874177d45e16a61428c646ffa66b93561b49858e91d\
        8532c46efb6680dd59b11bd92262191001da0367ca40a87059e65ac7be6a39e2919f38b464908ae01154918e6dbe235c9723716c309d384cb2ad8ef8\
        e704e34a4226c58100ae09f8d62fbe8b4e54fc5a3a739040b62110259c2839f14f51767aae2e6467eb0203010001a3818e30818b301f0603551d2304\
        1830168014db8007b9622cc5c3fdf343e2665125bbdbf41ccd301d0603551d0e04160414d8ec6dbeb76fca1363ca27cc9c5ba26936b6f268300e0603\
        551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300f0603551d\
        240101ff04053003810101300d06092a864886f70d01010b0500038201010041969918a6b68af2ad63cc1c59cbda4bc8fefc0c715c509e8e54cd6190\
        167aa0a9180aa6035e78d266cd3ba06553d67cadfa70f7a15183c06498ed714076cc168412816086fb598103d647f339fda98f4881f3b7e996dec5dd\
        259fe5824780ea735a9d6ffd015ddb5a56027d680e747887ca6ee1a4ab24ed4c07418a1bca756090be28c5257e2a09615d819a6f6d18896356e8a3c2\
        d02f4f0b2bb73c41b6d5662cac518d8b968e3a59d34d6f33037f62f2fa99d36de980e9128716013af51d8ac835e71992abe4b32597f9b3543259dde4\
        5f915102c00e1d6273825bd0caa7905f77c8b6cb61d5cee22688dc561cfc034cae5c809ed649e1820ef64c4aa3ff74
        """,
        "inhibitPolicyMapping5subsubCACert": """
        308203a23082028aa003020102020101300d06092a864886f70d01010b05003054310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312430220603550403131b696e6869626974506f6c6963794d617070696e6735207375624341301e17\
        0d3130303130313038333030305a170d3330313233313038333030305a3057310b3009060355040613025553311f301d060355040a13165465737420\
        4365727469666963617465732032303131312730250603550403131e696e6869626974506f6c6963794d617070696e67352073756273756243413082\
        0122300d06092a864886f70d01010105000382010f003082010a0282010100e4400a5d93022daf446359d33db91c70eaeb71b48f0c14381a4c535b46\
        64cdc403a13a099d4e77cb40b167de5bdb148fc2b69beb799dc9ac843d318d478b97d2550a427b5ec608dfce182903dd37de9687e78d95b5911a2fc3\
        7e64a22b079b55638a562a3bccc7efe2b2dd1440d84943b6eb6009f6d38173c95411fa9988df950ff0007ca5d67e8c96d89f292740215fbecff4302e\
        ccc8992af13adf2234968761bbd44a31550fccb5eaec5058f711dec411581af180b66b957c27ea34c47d16efa5a18ab06fa2800179d787f0d1ab64c0\
        56f78c19a331ba80a4e133e592bada1e2162b498179c5b88b03d7d610d62c97dbc73a5b7a5f16371ad7f31050e006b0203010001a37c307a301f0603\
        551d23041830168014d8ec6dbeb76fca1363ca27cc9c5ba26936b6f268301d0603551d0e0416041435a7d4e14b744e55a871b4427f32fe041ac901b8\
        300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d\
        06092a864886f70d01010b05000382010100adf0f9deb9a89c3c6c07b54bccfea9b1c0f2be6aa840629bf01823c5fb8d0b90097e57c16dbb6509e30f\
        70121f16dc9cd2710291f68efed4ba65bcc7c94ece7baf7e8d53ae7d0d2074f2412132c20f7ba119752099341d7245dd6b6614eee6bc359234e3456b\
        ee29debedf038e00707d712d52539b30218ee0e62d501397850f725b929190e06860c92c3d2c2d858162c3dda091a824fe31f07c1d7a54d22cf6efe7\
        d3ff38f26e01cc5ef0369ed2e621bbcaaffe7c54f459fa09ac8fd36494e623259325f846c1a579f62adad0faf3cc9ba38b8c3ad93a41002fe229b794\
        aad2dd44704582eafc71c04a57376f92c1c3a33841fb25af419370aa3206a0a6fa3b
        """,
        "inhibitPolicyMapping5subsubsubCACert": """
        308203d2308202baa003020102020101300d06092a864886f70d01010b05003057310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312730250603550403131e696e6869626974506f6c6963794d617070696e6735207375627375624341\
        301e170d3130303130313038333030305a170d3330313233313038333030305a305a310b3009060355040613025553311f301d060355040a13165465\
        7374204365727469666963617465732032303131312a302806035504031321696e6869626974506f6c6963794d617070696e67352073756273756273\
        7562434130820122300d06092a864886f70d01010105000382010f003082010a0282010100c3947b9d500c31782c84fc74d23b53b0fdfc2a3dec0cab\
        d83582debd572d346e14f445cbced681d30b64a330405172525131797b661f793786205fc50c6431efd1a6633326c836b51e404ef3ef6ad3f6c8f029\
        f6674c0aa9f82b25a430ceedee12ae6e6f27dd5d8557e79954233a43ec02af18f32e9c7f06700b32493ffad360d26085e714284e2db400a65955aa70\
        37f8d433c6c49f82c33fd6e08dfbe965c3ff27f21646f41244304defeeb6253e43b278c9697383d9add9808ffbb2176808e249481235a89ad23e471a\
        230a330a385ebb589c1ebfb7e3fb8b5e4605b8802cd26cb4209c7bcb8dd1ad6340d094c9fd635807e86e9991cfdf47916e0b9701b10203010001a381\
        a53081a2301f0603551d2304183016801435a7d4e14b744e55a871b4427f32fe041ac901b8301d0603551d0e04160414ae63cbd7e2c371e3f4ce6efc\
        35f49bd24d3edc17300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff04\
        0530030101ff30260603551d210101ff041c301a3018060a60864801650302013001060a60864801650302013002300d06092a864886f70d01010b05\
        00038201010087190485971ad63b2daaee1242fe0dba40dbc3c6770dd375e64c3167380d7e28fceb6d9447862a1eeebf76ff9cd0036b80b47df4ca51\
        6ef8e29a0e129d88f50e5a24e10259374e23befbf4aba3774f2bf07fe4b82e668ecab5eb379e36faea98ace012e543403c5e19c644f92fd39dc4a439\
        aaa44d3791b1cb16cfb33bd503cf7fac5cb77c70bed8e1f378b81a4a5fe2d0c214871fa20a8a750be4afbedd750c4de906a450972e80f8c12d2fd363\
        1d5b89fc8e91c72487a5b8f6e3afb226fea4fceb968d5ac0961883b948f01473d5567bc7935a657172efefb1278712fc61bdad345eed33fd1a1bbb3c\
        c3921dc65dc0b80fd758cae6a0bbd01657182e6e3666
        """,
        "InvalidinhibitPolicyMappingTest5EE": """
        308203aa30820292a003020102020101300d06092a864886f70d01010b0500305a310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312a302806035504031321696e6869626974506f6c6963794d617070696e6735207375627375627375\
        624341301e170d3130303130313038333030305a170d3330313233313038333030305a306a310b3009060355040613025553311f301d060355040a13\
        1654657374204365727469666963617465732032303131313a303806035504031331496e76616c696420696e6869626974506f6c6963794d61707069\
        6e6720454520436572746966696361746520546573743530820122300d06092a864886f70d01010105000382010f003082010a0282010100b48b77e9\
        f977d93d41bd0d24eaffc3aa39aea6c3905fa94476395bb1ba5ca8a09e2a1e2816a870a49ae05dfc008f928c1f1025c2502072a4b459f617c3bfe8d9\
        f899b955654c43d379a8490a69ed012316bbcaffabdabed8e731cc58aebb0f4a88876f6709d08913d687e2ae7a8a0ffca33e62711739b40ef6dca4fb\
        fe70c75411887ebe443e4008fd6db1d6e344c2af3942fcb56d0742510907e2d6ded2a2e962cd35dd440d14d1ff34bb914290d8153313c860297f7e2b\
        80d945cdc9f036d6c38fc7b04084dee0b582d33c39e0c714b739aa76f49d49a6b083dd57c9783b6e0e9e703a110a73e7220fdb0ad9b94582b03ce206\
        e533011699ffbd4b5d51cca10203010001a36b3069301f0603551d23041830168014ae63cbd7e2c371e3f4ce6efc35f49bd24d3edc17301d0603551d\
        0e041604140c954e2df345a0019bc1bceee99090eb5bad519f300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801\
        650302013002300d06092a864886f70d01010b050003820101002e6cd752b02ea0e1704001e6af43ef782db804e43a32fcca6b5d8487ee01940c40c9\
        68b522aa0392e22985d20741bf6bf83d0a6c0f7c802c3e2280c748c0ef0cef03121306365b208d1daf792869b3bdb4a509c623a4fa97b2b64ead98d8\
        585dc94928c8044155cd6812339a466ed027443fb0457ca04c11a45332aaf518faa4552c156b3dd12c5a47410109ce6fb4d7292102b98979d808edeb\
        3c7cdc75c48de42afc542aede56bc2adbc4b148a0aaff2b328aa23d426c5a9e75c1819d1c30b247d32ef119743b3dc53afc23e03d0c0644a083eb715\
        074af3f4c1f86e26413c30601b10aac2e74357d4d49aeaa1d54769dfda1d795d423d67d34b3273fe02b6
        """,
        "inhibitPolicyMapping1P12subCAIPM5Cert": """
        308203c9308202b1a003020102020102300d06092a864886f70d01010b05003055310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312530230603550403131c696e6869626974506f6c6963794d617070696e673120503132204341301e\
        170d3130303130313038333030305a170d3330313233313038333030305a305c310b3009060355040613025553311f301d060355040a131654657374\
        204365727469666963617465732032303131312c302a06035504031323696e6869626974506f6c6963794d617070696e673120503132207375624341\
        49504d3530820122300d06092a864886f70d01010105000382010f003082010a0282010100bd1c83ae80cce489c1d42b1e3e6314d87c1359720522ba\
        7083f2075d360d528b2a68f80b8429cdc5e4f3fd79884384564b3f8f7f7b254b32aa51296b27dd1a8d41347ab5a22fe8d017c772cc9b5dc1e6851622\
        78bdf1506725e3ef5d36cdb4f3a9d3e59b8e551e20ad59694b8dbd46676d9f2ea4fe6a4073f6a5bcf9ac81a854b1214587c2e83a0a8fae2560155fe2\
        7c6064f6283c090c3171c581248beff2d14898f3b1b5a4c4f5ad5b3d5ea165b0f34c8471233f1cd851ed8cf9c8e5e5ac9a1069439fd3142f88ed127e\
        da725b812f63a35277f49e8b974e16415591110e671ff5f0766a2b90f25b51134bed7a2c4d5f566838687593a470f6e40b3bdfd17f0203010001a381\
        9c308199301f0603551d230418301680144d677e8ddd3919afe826de0e013478b17510daa4301d0603551d0e041604141d04cf7627078f223bc2f482\
        2eeee6dd13807b53300e0603551d0f0101ff040403020106300f0603551d130101ff040530030101ff300f0603551d240101ff040530038101053025\
        0603551d20041e301c300c060a60864801650302013001300c060a60864801650302013002300d06092a864886f70d01010b050003820101003e1fdd\
        57a152cd56533bab34b6d66317133ee58ca2f2053e3bbe2b50f530a02a35cc74074bf12533b9f393648c5325bafdaa065b7c4d1a28d6ad830405bfcb\
        a2c1233db07d1ea72de29b7a6a14f4a04eb61542352752c19316b409f0a8b8bce837f76b4812e5b0cb6b62e0eb8869abe06205e0c640a740e04853fd\
        41c1ee21685f411309c4d066353fe715b849eaec4988ba18a9a9256aeda5d9a78421aeb77753d2c2555ec8f60e743162bc1ee2ef4e5ede63cbfa16ab\
        e86350c69295a1ea258c9bf74898c0cf0dd37c37b33ca00b9ac1ed93ba83e8edb7af8fa3f2affc710a9f07cdff68bdbada848de0ebfcbcdbe51d5d41\
        d015e02c472b20fd4ae0ba52fb
        """,
        "inhibitPolicyMapping1P12subsubCAIPM5Cert": """
        308203ea308202d2a003020102020101300d06092a864886f70d01010b0500305c310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312c302a06035504031323696e6869626974506f6c6963794d617070696e6731205031322073756243\
        4149504d35301e170d3130303130313038333030305a170d3330313233313038333030305a305f310b3009060355040613025553311f301d06035504\
        0a131654657374204365727469666963617465732032303131312f302d06035504031326696e6869626974506f6c6963794d617070696e6731205031\
        3220737562737562434149504d3530820122300d06092a864886f70d01010105000382010f003082010a0282010100cc1a6276c7bcab7de9ba8b249d\
        1d182a61c4fc8416fa60fedc30f688b51914e2f135fff87db803e872279ef32e3825be3cfec2eb23e24fe9f313d4793168a322c7d47b3df672874c06\
        0764007c41dca66f6730bb8c6a67072e2d0eecc93bbec9a51f1b9ce663bd96dd9743c7fcecd819f21a647bcb8274652f87274647aab41817c9777d35\
        0f9d06c548db831b6e2803b828d176e1b5bfb170461051bfaf2395663add90a48c976d070880fba63f12735ac73e35f9a3dca4456d57961b0cbd0200\
        6b84733a1d015e6fb360a65bb490ad66b8023845baa5da84768494f99c9bac4ea3b67e079781412dbebc27e1637e265aa515e64ffafabc62901b1ef3\
        54c1490203010001a381b33081b0301f0603551d230418301680141d04cf7627078f223bc2f4822eeee6dd13807b53301d0603551d0e041604141287\
        1b3567f0bca1a036ba15a82919ed1a9b5b70300e0603551d0f0101ff040403020106300f0603551d130101ff040530030101ff30250603551d20041e\
        301c300c060a60864801650302013001300c060a6086480165030201300230260603551d210101ff041c301a3018060a60864801650302013001060a\
        60864801650302013003300d06092a864886f70d01010b05000382010100244b6f204c9e8435a2289be88c3eb9e9d6c5dd5924bc58a8bd893d07476e\
        e2baead7e7c7af9296e6e84a3b91bed209d00266f6b360d03160e8a02ff0f543b3b9a830903e98d86b30186ef8f5038410ea1805cb94e008260508e9\
        f2367c6f95b39d01ca0e593466d06d3bad54ae6779189dee36febdd317b0fb3798a97456b51ecc8ebfaf39453dd754e07d3176ce452863a506c38dea\
        0b3f64ae9266a10f0acbd06d70e6178121c13a6dc4b40f8a308a3f9a69a2bb4cf186f0494ca5a102c4697a3a2ca9aae00d4a666cece3f29c36b5c242\
        e0af2606fcfa385a344c4aa80f1e4b3999010f8bbc1068d253781cd8ebba4542f8e7788ac8c379203d1b458167ff
        """,
        "InvalidinhibitPolicyMappingTest6EE": """
        308203af30820297a003020102020101300d06092a864886f70d01010b0500305f310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312f302d06035504031326696e6869626974506f6c6963794d617070696e6731205031322073756273\
        7562434149504d35301e170d3130303130313038333030305a170d3330313233313038333030305a306a310b3009060355040613025553311f301d06\
        0355040a131654657374204365727469666963617465732032303131313a303806035504031331496e76616c696420696e6869626974506f6c696379\
        4d617070696e6720454520436572746966696361746520546573743630820122300d06092a864886f70d01010105000382010f003082010a02820101\
        00d2f45c4ffa4192cb1a63f8e404ba168936149deab63cf2fa790916527841f760be42c017fc1ffda09b897fe9e352edba449b4462d6c153dfc0deae\
        59946f65c8f848ec61211020bd62b85abc0db60a95c06344de5b7c00e27cdcd15402b2be1403431f6aedcdb63c8a024e204190d07d423f260733483a\
        3bd81b00237a880064c5ea1252b0052fabbe7230c583b1eec2ddc2d03819cd9664df39a2f362b84727d09d0e67e2c1478491c20ef898df142f5bcbbf\
        802ee8e0bc5e5ab3c9592827da3154972efbd65f9b839e7b0fd09b478d071f7eff24d7f7dbc725c07205ab0c1e535829d8c373ebf2286d3bdd48bf5b\
        d008125236f0a630a7d42b6e378a78eadd0203010001a36b3069301f0603551d2304183016801412871b3567f0bca1a036ba15a82919ed1a9b5b7030\
        1d0603551d0e0416041490939cef760aafb97f2d665222784bb147fbb1aa300e0603551d0f0101ff0404030204f030170603551d200410300e300c06\
        0a60864801650302013003300d06092a864886f70d01010b05000382010100a58d0bc18131afddd9ae65b392d237805546dd0e2b600ae353744ecfd0\
        03a0f9684dbd8789d2731676d08ecb07ef1f31cb8dc9f4f6ad916e060650eb63aa69df97b03b011518f83484e897a337d4e756f3a0decdb736ef6b40\
        ba40362aa600a3f6788fefda835ebb95e50abb9b5ffb90b3ff1ac0c7cfc56d56445d2dca932a6b961fdfcb6ed469d7b06af84281cf3c2932c5dc3327\
        4cf835e4ebffd1212d0d9e3ac1dcbb5780fb6a8e7b5dee90576a4f50797ac399af802b6c719902a9fd3e00bdc050bf3592cfb05208419f309405d9fd\
        2ecbff95f1d82146a744eef3d1512da3587ee28b7f5e30d21b59ea2776d3009fbe541ee9049306ba21de884ca12903
        """,
        "inhibitPolicyMapping1P1CACert": """
        308203a63082028ea00302010202013a300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a3054310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131312430220603550403131b696e6869626974506f6c6963794d617070696e673120503120434130820122300d06092a864886f70d010101050003\
        82010f003082010a0282010100d3737218955c5bb73cde951d7977ecb7e5e8259dfe7cda6c5cb08a1780c9725084aa518a3ae11d435f594159a72d2c\
        f4b71740289b4f00171d3bcd9bb6c4b08c4fedb673048c7225792b34c3bf3809b5c46a3d25e31f003aed2565ee2f32f22ece0e66c99c8cc0a89c9c02\
        96ee4ea0746ee4fcc533950f83e74b765f0ff37d9483da250a6a7e4750e1d9eb9981bba22e474b35dcbc08e7cd1580c7026f06a2ab9e6ae68f50c58c\
        1f81b81954e42acbc1eb3a01c95e47377ee47a4fef68b6ed9b74630aee16a79fe49a36c731966aab7ffc9bc1466729276bdb37bd511c4cf0d2d40e61\
        864cca8bba9aaa2adbbc117353c2cbb5ff248121a8f9a001bc64d4dce10203010001a3819130818e301f0603551d23041830168014e47d5fd15c9586\
        082c05aebe75b665a7d95da866301d0603551d0e04160414beb69dbd297f1aa1d98be1a480688328ad4af001300e0603551d0f0101ff040403020106\
        30170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff30120603551d240101ff0408300680010081\
        0101300d06092a864886f70d01010b0500038201010014895b667d5cc08aa01e812b202f134b64ac5b7c5cd9c81e95190c93d4280ef92a04d25d7934\
        67eff86230ac6d8dcde15daf61620145b403cd5b7ebb1d04fdf9545220fb71776eb49f7f10983366eae99716edc17e8075ab92cb05b096932b93f97a\
        d0808ddf24df4126ae9639ebb1370a7bd4ea629b721a04b1c6b10f5d7bd0fe0c7c98a8486373c4442b996f6598cdb610f1cc897bb4371d82c5b845a0\
        4cdea0d997c245cbb85cc06c9aef2c4faacd2f453838e53a6455d90b411e8d3863e4dbcd3d8ce69f544e7e066f3d8acd00726341770268c04dea875b\
        2e400a62619a2913240943d0052f848730dfb86c63d8915b1f99a45467e9a0b797bd2df891f3
        """,
        "inhibitPolicyMapping1P1SelfIssuedCACert": """
        3082039f30820287a003020102020101300d06092a864886f70d01010b05003054310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312430220603550403131b696e6869626974506f6c6963794d617070696e6731205031204341301e17\
        0d3130303130313038333030305a170d3330313233313038333030305a3054310b3009060355040613025553311f301d060355040a13165465737420\
        4365727469666963617465732032303131312430220603550403131b696e6869626974506f6c6963794d617070696e67312050312043413082012230\
        0d06092a864886f70d01010105000382010f003082010a0282010100be211402bac58ac69c4f26a8bcb88dab320fa4d7a94c082ddc7d331466167836\
        545a00465f1e1e3196b78f1774eaa21b200b43af1a5ba58893e0195786001565e549d0724164c24c4d2d3346f69099b1348a9bccd30177345c3f8c8f\
        1da2d748fb77018660787b86ff31810d2882b0ec17662141b25d28f2ee704deab3a523043dae59b3470de1fefb9e962970eb00a37af959eccbeabfe7\
        c7ea23e81680fea23f33dd10c46cc0d11906f69eee2548de9a4c7583b69069432fb275c3c9739da7302c950072d7dd5ebd3fac4380f9a5a6d1f3216a\
        bed21f91e408b708f8f735eca3d099a695e8856442fc794dc3df1aab56dc55684cc0b926dbc951f459fe29eb0203010001a37c307a301f0603551d23\
        041830168014beb69dbd297f1aa1d98be1a480688328ad4af001301d0603551d0e0416041497cc425ed7f815448bb3975192dd6c013b2118d8300e06\
        03551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d06092a\
        864886f70d01010b0500038201010028f7bf117e381077c15807af7cd0d5ce4775b9fe08b82c9fb6b287635f1efa290e64ec3c297cf3e12cdc1eeb3d\
        77f4c1d33f623cbd387d111f5480aa13146aa07d2b70cc7127cb5de1ea21a0429579473fd56ae71fc2af75e3938f5bd69e91b7166dccd051e82d9156\
        4296c5284528c2ee456391a018f9e7b9d533c423f603eea85f10c0845564cd95406a2945b43acf4f405293d3b5fefe430a67d5b00945630cd747375d\
        4668e288b8794dbe8071ddae2608b56e340262235b671e4481c8038c7b98ccbd890628528452ed173773f4eb724703abb2032fb8a4757ab5bb1bd3af\
        5e30e92df5d79c5b17787e6be43dd8fd33106bb549956d3cf9694461cd3072
        """,
        "inhibitPolicyMapping1P1subCACert": """
        308203cc308202b4a003020102020102300d06092a864886f70d01010b05003054310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312430220603550403131b696e6869626974506f6c6963794d617070696e6731205031204341301e17\
        0d3130303130313038333030305a170d3330313233313038333030305a3057310b3009060355040613025553311f301d060355040a13165465737420\
        4365727469666963617465732032303131312730250603550403131e696e6869626974506f6c6963794d617070696e67312050312073756243413082\
        0122300d06092a864886f70d01010105000382010f003082010a0282010100edb1f7f84cc21ec6083731671f32d23ff82ecd50a30dfacb068c3d6962\
        43caa5e277949997224f959fa18daedbb9e69050391e20431adf0d30477574901a10716796e0eba2c94f95b87ed5d12197be384d6ae8686097113685\
        1c5358de33f3a375d553f43e622cb67ed2b4673495687cf73aabf9dac72e5e6e618051d2aeddfdaa8257184ae567d4bec7bb767c59df01e3baabb7af\
        620250b05ef225d6cd4027ec62705fcf6bc5be73f021718499ff1a36b3bbaa070f83527b025299ebede96042f86cbbb0526b71719c9f4f990a2b16c3\
        1b083f887a2ff4aff95f6f319ee047a539ae4565680e00779200712c5fd9c575cef58d48bfa93e7b7b80b19a552df10203010001a381a53081a2301f\
        0603551d2304183016801497cc425ed7f815448bb3975192dd6c013b2118d8301d0603551d0e04160414f3cd073f8330d3c70262dae6ca6c01a5b1b6\
        80cb300e0603551d0f0101ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff\
        30260603551d210101ff041c301a3018060a60864801650302013001060a60864801650302013002300d06092a864886f70d01010b05000382010100\
        598cb4c9413b914795aa11dd34975ce79fb2e4b3fd04a733fec6bc9776aaa3b46328e9a3d9cca0b7d07b1380d1253d92ba8b7d1a9feb1d53efd1c927\
        43fdd20c1c18b47092295ddb078790a799c288ca566805976a651336aa58f6a10e2489800ad83b6cd2ffb78e9e18e5a18b1cf5c143033061a44beac8\
        cdff9426a1ce04051d9048cff28b945814e536c42bc05c5cc75bb51a2bb158fcc80088ce575c6d50f48b8a0ed2bf9b9071c99fd2f1e1d8a90cb4efb5\
        742a136d5df440b5af6d5c33c338b50f33ccbc05aa4d55f0150ad87afe66521e1727bc0c5c7a79596e3daa675a9907882889b1cc8b201da5652a5d8a\
        7855fa44459a2774aff94eca27579aab
        """,
        "ValidSelfIssuedinhibitPolicyMappingTest7EE": """
        308203b130820299a003020102020101300d06092a864886f70d01010b05003057310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312730250603550403131e696e6869626974506f6c6963794d617070696e6731205031207375624341\
        301e170d3130303130313038333030305a170d3330313233313038333030305a3074310b3009060355040613025553311f301d060355040a13165465\
        7374204365727469666963617465732032303131314430420603550403133b56616c69642053656c662d49737375656420696e6869626974506f6c69\
        63794d617070696e6720454520436572746966696361746520546573743730820122300d06092a864886f70d01010105000382010f003082010a0282\
        010100ce54a0c5e47d9996760dfbe5b0db0c95faca475cba1896387dc886eac0bd0e8441eeca9afb7946ea9cc39e073ff5dfccf6ef39ba49f800c02c\
        3d90208b95fa439773f5bcb1b6bfc008b2ae9b3470589efceef55235cd45974d838a626aa5a5602ada6f87be19d0b8b611438d37156633ceaf708ebe\
        2b5a959cb316b5dad2a50c7945c3f46a4e17b55731485281ad3a59c3b9299487a73a25c121594ee5fdb200359ca5a270dbdf48d27fbeeefe2f42b26d\
        dc75ace5a0c0e227fcc3952c42f7d63cbe886d8852e6ca42440bb64daf13001fa663693fb0bc98a3fd47574921206d50e49d6915dc34f754e432739f\
        d1cfb21b8f017971b6df4b27b134d5a55f032b0203010001a36b3069301f0603551d23041830168014f3cd073f8330d3c70262dae6ca6c01a5b1b680\
        cb301d0603551d0e041604142d8484ff6c5c1b0f82443e538647d35032e4fdb4300e0603551d0f0101ff0404030204f030170603551d200410300e30\
        0c060a60864801650302013002300d06092a864886f70d01010b0500038201010044a5c3bf426c8c0c3eb2f6c51552c95a7dc56a7f57e2296fd973e3\
        736e53d99f1d779c9dc3e6bf7d2b99df4ae8c262f66059d6797f43de2fb2e78d9e04441bcc7923fb5a1cfc9149ff7e0cb6bab38f7f53826ad06ccd43\
        d5239bed8dae2d15e966eda33d4b8095dda33c9bc56710874dfdcb45bd5d5bc17ab80b364ab7d975e14203b7d7a062513b8cf87025b244e3906363c7\
        4ab30a340876c9616ae7aaa58f888d99dbfcebf332f0c35fce5722ab90292ec3e14c8662470b808809c391e5548e8d2ed4f72227da105197364ee12a\
        714b9d8ed975eb34c4c39f50424f6fdb51d76e83014b8414690f1686dc0bd2c18e30d292c35dcb82a15e5b920fb30686b0
        """,
        "inhibitPolicyMapping1P1subsubCACert": """
        308203d2308202baa003020102020102300d06092a864886f70d01010b05003057310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312730250603550403131e696e6869626974506f6c6963794d617070696e6731205031207375624341\
        301e170d3130303130313038333030305a170d3330313233313038333030305a305a310b3009060355040613025553311f301d060355040a13165465\
        7374204365727469666963617465732032303131312a302806035504031321696e6869626974506f6c6963794d617070696e67312050312073756273\
        7562434130820122300d06092a864886f70d01010105000382010f003082010a0282010100926b439cf46df53e1d1fa1efe46893d27bcb868f45de74\
        384825f921a7c012e8750d718326548498126c879a2c2c39b9851625e7718754d03381604590f9548305a458c8bb8c60d264579be6289a3064176786\
        0ada608d18db3bdadb8d5c63d35a109ad13ee7de4fe0e15bcd729791bf6295b16fcf6cd5289fb569310d28977d8c1f524ec373e4d4ca551512afa585\
        fa09fc1c9a1fae9b1075954ea903a4e86001e052b5ff44f2366cb01975a411b33558979e8d29c7b8d5f5801463942a2bc0e28fe4cfd3e664f529950f\
        c7816193cdba5cf28cc46bc2e3128d7e98e59a01c61fb2e9b126cbbfee1413468654f70a6e4c31f5bed6e4eb79c7673dbab9fd5a7b0203010001a381\
        a53081a2301f0603551d23041830168014f3cd073f8330d3c70262dae6ca6c01a5b1b680cb301d0603551d0e041604143e4574a28bd2f1568c460166\
        787024c622c1039e300e0603551d0f0101ff040403020106300f0603551d130101ff040530030101ff30170603551d200410300e300c060a60864801\
        65030201300230260603551d210101ff041c301a3018060a60864801650302013002060a60864801650302013003300d06092a864886f70d01010b05\
        00038201010075f8af16b89d4c4dd72190587a898fd877aa8f8b57dd38836c24823a222cffad3c427652edad1ed7fca5c8f59ec55d963003aff47bdd\
        690dc7b5e8d9a413ef7341a6bb5338e6f09d8d00bfe3f3166ed2959776ee05e711716662cfdb1f6a32a1959cd7212c8ea7d1a359f1fa398b4fca98f5\
        c4cbea223e0d484bbe456c9abc9cdc54866d55689404641ccd1de3c604ece82cd631b5c57bf747ac3cdd05bb4b93a67ae3b0a8d7d0a0d3b23838fdb5\
        81007b9e899bc65bff1076db05a8d591df803e0e8d343095f898125375d74294c6892c7427a3fedfd16b44f7d325c7542087d2528c6e4c3572e14ce3\
        fbae9fc4c88069a208e29840e9f0650a3da65af06bfe
        """,
        "InvalidSelfIssuedinhibitPolicyMappingTest8EE": """
        308203b63082029ea003020102020101300d06092a864886f70d01010b0500305a310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312a302806035504031321696e6869626974506f6c6963794d617070696e6731205031207375627375\
        624341301e170d3130303130313038333030305a170d3330313233313038333030305a3076310b3009060355040613025553311f301d060355040a13\
        1654657374204365727469666963617465732032303131314630440603550403133d496e76616c69642053656c662d49737375656420696e68696269\
        74506f6c6963794d617070696e6720454520436572746966696361746520546573743830820122300d06092a864886f70d01010105000382010f0030\
        82010a0282010100b6d405d519079b1fc007048a1ec31c26cb8db11f70ee4d2e46602f601578a3a788de3a174b242336b80cc730ced089bfae498474\
        3bf09dcfd34a43f369f60b9d878f5782d18ccdf96c8d233b4a08a34b6a85f7bfd362fdf0abc064163013b3f3d7256a364b6550b8f71eff21f3a3adcb\
        3bc39b1239c7702d63e2be462d8efbd7c460c57c3a35e2434973b1c09b458cf2ccad71054953a23e1d2f6dec3710cd71f627aa26a5707126a2054a57\
        a886b06f125ccdf8b652a4ee8fd4956bbcee39b17caab0dd86474d51838415cd88cee55520eb24a2d3dc001e0fc1b0c41c5c34d9d730745ac6e41507\
        86976f20e984cb9231417c0ccafb1dd0f86ffe4c2a370feb0203010001a36b3069301f0603551d230418301680143e4574a28bd2f1568c4601667870\
        24c622c1039e301d0603551d0e04160414b21707499f8c5f97fda540f2557f24436560ba81300e0603551d0f0101ff0404030204f030170603551d20\
        0410300e300c060a60864801650302013003300d06092a864886f70d01010b0500038201010018ddd7d6b40b74cd5b1289bbc8022de34386c7b55aba\
        8d2a3e8bfec2976136a9ebdf983ad2fee50fc238d45cb3ac25e8b21483e5fe507cc8d0bc2a44f4a047b53d3af7e202f0f534e72eddd945d09b2aa836\
        59132ff58d4fb018164d1718103fbfd14f1443178faf6a721c37ad76926e4fea61c2f45cd86bef275d148d526f442570e76d4fb87c03c85f09066a6c\
        25048f39efcbfa39cb58e7a10311ce788ec231aaac75da6a244aba2d9e687ce57b25a14933162c72e8fd98b44a7174c09e7594a7ff4fceb50623ac2b\
        d561b939d102370407a8ef6cbb17847a592c0218aa2b8620d411497a9a50bf27cac1dfcd8f0ee88704d805cb1fa238922e5d9afff1ce
        """,
        "InvalidSelfIssuedinhibitPolicyMappingTest9EE": """
        308203b63082029ea003020102020102300d06092a864886f70d01010b0500305a310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312a302806035504031321696e6869626974506f6c6963794d617070696e6731205031207375627375\
        624341301e170d3130303130313038333030305a170d3330313233313038333030305a3076310b3009060355040613025553311f301d060355040a13\
        1654657374204365727469666963617465732032303131314630440603550403133d496e76616c69642053656c662d49737375656420696e68696269\
        74506f6c6963794d617070696e6720454520436572746966696361746520546573743930820122300d06092a864886f70d01010105000382010f0030\
        82010a0282010100e1ec368853b422b69825c064305418788338a083150d658bf837d085b9af5c333d70b4bf2280472b907ddb4bb1310b85c3aae647\
        e5442943faeb32f5b931c33c0c1f32a07703aba3dd4c7b6cb3043f22117d23119c1d8942eb15dfd880c593f4156ba3c611af1af8cfffff13cae66de2\
        921e8b2432615b03a3718ca1b8e87c091e44eea376178f30fd19f726439511f63347ec77e83504e2a619f69acfd4413d7fcceead8a8f35f19145fa2e\
        a5200d4978ef11de1626059e2fa1dcd0a9c46f14ef1b2c1d219168a5ecb1c961698b90e19745e83395624b922a2f6c86eb2260b6b9e1930455eaf4d1\
        af4a59947ba5d4b3cb55ff76c061c67b755d897441c08ee30203010001a36b3069301f0603551d230418301680143e4574a28bd2f1568c4601667870\
        24c622c1039e301d0603551d0e04160414065093ecd6de47fd77646909c96f86ee647e1d66300e0603551d0f0101ff0404030204f030170603551d20\
        0410300e300c060a60864801650302013002300d06092a864886f70d01010b050003820101005de1fa6bd05101012ee95fe6a769aca747a570667829\
        5681b4499d05530393bd4014f34708f06d1024272343b1e8ebf2a678ace739bef35c98f48fa6e676552f3934d0083b5d421dc4c5ad31e18bf5b3fc29\
        dc554c16df24739577d400500e3e3cd08ac58c75b94d917b96c484dde1e9c4a925ef4a0a89d99d6dc5546cb1d19b5f92f1160050cad09f5909a673fa\
        d54449660898a05cdb09881cb30688adfd28159c1d4d9fc2b9e5e254b25d95b564629e2ee85a02efb3a8eef7087bc930f22d5bcaed8f68e9888e9988\
        e318ce06561bc27a8e786ed7677bdf81a555319fdfca09275be2e96596a42929c0903ba7ecf9b95913430a24519fcad52f4348627b8a
        """,
        "inhibitPolicyMapping1P1SelfIssuedsubCACert": """
        308203cf308202b7a003020102020103300d06092a864886f70d01010b05003057310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312730250603550403131e696e6869626974506f6c6963794d617070696e6731205031207375624341\
        301e170d3130303130313038333030305a170d3330313233313038333030305a3057310b3009060355040613025553311f301d060355040a13165465\
        7374204365727469666963617465732032303131312730250603550403131e696e6869626974506f6c6963794d617070696e67312050312073756243\
        4130820122300d06092a864886f70d01010105000382010f003082010a0282010100abb5ceffe3f6150ef4ab0232d20ee9f99d4f21b1be64e8d62067\
        0d890e324ba7613aaae61c4be904506c076981360b0c5e93a4f125f16c1877889c8cc1f68effc376b7f55387a9ed2ddc1de5c9bf48b8d0147c7fe50e\
        187bfd5c240264f595f42cf0ded94bb0304faba7a91b533153efcb39d77be33efd7531e636a08a2e33ba7c6a2062a4a29f61f7e0e540001c534a3768\
        59815efa6c8dd110e0b0ee2fcbc5196fe72233568fc38434a643c8d6d06425542515d55b55ac2b3a4cd22d48ac42d7db24e6c5313c0a6854b6258af4\
        1966c10611f5212e1d561e2f92d2102cd302a639132efa0554ef4a1fd54a9d9cd6e14ac172fa9b5bbceb90a7ebd9e0f8a41d0203010001a381a53081\
        a2301f0603551d23041830168014f3cd073f8330d3c70262dae6ca6c01a5b1b680cb301d0603551d0e0416041459b96c64eaf3ae96eab6515c258f3b\
        cfedf5930e300e0603551d0f0101ff040403020106300f0603551d130101ff040530030101ff30170603551d200410300e300c060a60864801650302\
        01300230260603551d210101ff041c301a3018060a60864801650302013002060a60864801650302013003300d06092a864886f70d01010b05000382\
        0101004c947c847a544bf126f4927be6375f3883a59810208ed423a8c8c7d2b666fe1fd7d30852ff71255d2f6a4bfdec3ae84529e6006926beda7bca\
        bea1d599e1d14803802991f3e4067bbc24a2921f8a476171329e5633672aaf08fbabe72a77a7c7691ad26d97cf40332efeb066ea3db060b6f746fcee\
        b8c1691244a06dba92345540999acb7c1b0fdb4cb2f0d2f31d7c089eac14e2523fd367a4bb2c339be65176f0cf416b7b471a260bc2961d1f78b42b05\
        b65b59b0ceabfb6d16283f78efe5c93fa7e9f0a78b1509039522371046811a3549c0616bac9dc61f4024076bbd8b0d3e1b523019d4f09f83fbb6ef0b\
        518c22ef2fe24975dc11068840075710f1d59f
        """,
        "InvalidSelfIssuedinhibitPolicyMappingTest10EE": """
        308203b43082029ca003020102020104300d06092a864886f70d01010b05003057310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312730250603550403131e696e6869626974506f6c6963794d617070696e6731205031207375624341\
        301e170d3130303130313038333030305a170d3330313233313038333030305a3077310b3009060355040613025553311f301d060355040a13165465\
        7374204365727469666963617465732032303131314730450603550403133e496e76616c69642053656c662d49737375656420696e6869626974506f\
        6c6963794d617070696e672045452043657274696669636174652054657374313030820122300d06092a864886f70d01010105000382010f00308201\
        0a0282010100a7940077ebbf528b3b5c99a91623314b651f0a85f84bb17667c5fe1f968444e2be62669ccd2d3031271a0cd5e2aa27d4be7b6bd8f115\
        3c6a6301d560ef5d683f8c8950eeb2c658d4a9997f0d557bfffa913e40fbe8c502231371d5dc4baec39de8f0e6155dd9712d70e51e9d07b13800657a\
        8c6da290c1c0a75507ebdb099f16cc282b698a0ce9c584d0b5c1fdfa8079f65324900b52934934f4dbd6d061e50d1ebeb2e6604071df989315f02d7e\
        5a2b698d99dc092952ea373442762919ecad20f637255ab923dc5a6a206c28b400c5ff8dd9748dcecfd2a1458335f3f2b41954754f61f0798bc79641\
        e8e57c7c5d06f234c7fe427daa13adcce046bb3dba070203010001a36b3069301f0603551d2304183016801459b96c64eaf3ae96eab6515c258f3bcf\
        edf5930e301d0603551d0e041604142a7978c8c6233c659dc32818dba78a0b2956829a300e0603551d0f0101ff0404030204f030170603551d200410\
        300e300c060a60864801650302013003300d06092a864886f70d01010b050003820101009a3ceb47eecbc4239886a89a9dc1c58388c05dccbc210345\
        c3c337a7dc96348bac3e5dd4c130467f5a3a9e7ecf6e9fac58faeab1d4444df3a4fb5e3e529545c3022ee2da4d74d64d2901aca2f68c8c676bd596b0\
        9d2c4683bb3b69169303f10deba6ebc5d590a2ca0354f0723630c8ab32f1f3d5087043eda9548ae94ba4031e94a8f3f26528f7d55dd52bfe730afa5a\
        4a67a4cc1766458a11ca14f2084f528aaaadaa1f8c3896274111a99f5a8fa7ec1902a1fdc7883e96cb945635379a597cd6bc1018701691efd901b526\
        cd9224c368ba1b4f1225485833a6b70ac59ab5ed72d67af2cd68ec54ecc444ad57d5d90a0b91ac626d57dfa08e719abe96422c87
        """,
        "InvalidSelfIssuedinhibitPolicyMappingTest11EE": """
        308203b43082029ca003020102020105300d06092a864886f70d01010b05003057310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312730250603550403131e696e6869626974506f6c6963794d617070696e6731205031207375624341\
        301e170d3130303130313038333030305a170d3330313233313038333030305a3077310b3009060355040613025553311f301d060355040a13165465\
        7374204365727469666963617465732032303131314730450603550403133e496e76616c69642053656c662d49737375656420696e6869626974506f\
        6c6963794d617070696e672045452043657274696669636174652054657374313130820122300d06092a864886f70d01010105000382010f00308201\
        0a0282010100ed46eb8f598d3fe35c04cc86dacafb1fa719eb2de58fedf11ba21f0ac7ce4d68254a791bd828e5348c7f363706627d5836e6e20e07b7\
        d6b1bb09935d3bad4d1ad6201718809770d0b60d8747eb1e4d683b87c65d4ede9b095d9c7281936a3b42ccab5f25bc448c2f9a87de0dbc893e207704\
        bbb2527fd03de1e7dd4b19c71127954dab7b68f916ed49704d467fb9ade827ed56c1d50ddca815981f660db0130987e2464eb744bfd7d5c29066bd82\
        a981a7861f2e81999efc18280a526bbc3c34ad89dea603f163257f5c34c77b517f282725502b765fbe27f64c0819cca4f3d8bda64e139abe16583912\
        562b810729be7ff483c67505b20838776936eb9bda590203010001a36b3069301f0603551d2304183016801459b96c64eaf3ae96eab6515c258f3bcf\
        edf5930e301d0603551d0e04160414b0498c17ecf7cd547c70d0976f8d3081e0aba1c7300e0603551d0f0101ff0404030204f030170603551d200410\
        300e300c060a60864801650302013002300d06092a864886f70d01010b050003820101004a1585dbc1270e536adc108b0999cb3c1135ef7254714cc6\
        5bc337740ffe5815ee8ed0f4c422839d6332fb64153599226a8e28bc1241859417555864bf5946ba5c7a929b90c2ffdf1bc1c1d1eb1b7983af1ac467\
        b4e40cdbcbe98a808a9f6fbb8c6efd4944705c62cef64e10b5028456b6cec90abe922d4eaf8654201b0a9ec41ed7848925637fbea00e7efa00e92b4b\
        ea5d0b1e81abe7c4d9744caa20d79c3ead14c3e29640ba4da2afff446e77566f4feb2ba3cee9812dfea5949208d62ceaa2d7f2ee38c53d2d1acef254\
        3be2ebb4d31907465ffbcfcbd328f5860bebe7e7a6e9856f68e5f8906f31050b923582f23c5d8ef5a528f7b96a64b2afc8d9bb2b
        """,
        "inhibitAnyPolicy0CACert": """
        308203a830820290a00302010202013b300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a304d310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131311d301b06035504031314696e6869626974416e79506f6c6963793020434130820122300d06092a864886f70d01010105000382010f00308201\
        0a0282010100c26ed198a36accd541d6ea6e0ff5c390d4197b7df456e242bc037daad51b98ec01090d889b2dc6db6b4ea34834b1dd05943bac7243d4\
        d9b7d55b9f586b94905e57d0ab742eedd9abe12ce75f22f08c416425ec776058bfd1188b764cc2ff664af22910b54dc71f39e1f2a226a39b1bf924f3\
        e5eb21fa7aad272f3e7967fe3f3211cd5b46c714e19ea0977f008e61c8002f172f644c9f1a66692868f25463539a62d76141cf39a30df38fac4ee7b2\
        b3747859a89d12b2508a13892340fc936ccd88fe3872bafc41a04f0d8ba395e169f7d6682f4a74b7dadbfe2f753a16b5611e00ae264e912759fb5d9f\
        978a18994552a624abeb8c0a142158393c9b5c31ebfb0203010001a3819a308197301f0603551d23041830168014e47d5fd15c9586082c05aebe75b6\
        65a7d95da866301d0603551d0e0416041418a0a07a6aff6a9d858224cdc32685f8bf8a3706300e0603551d0f0101ff04040302010630170603551d20\
        0410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300c0603551d2404053003800100300d0603551d360101ff04\
        03020100300d06092a864886f70d01010b050003820101006000b2436c62dbf85aa68a6dedc23ec0f17326d9f6792ccd3fe964c91929f156ed156ea4\
        df920f0149ee4be6dc07dd829f42f0c125c8ccc27a0acdacbbd5262a8c7fa6c3171fc50c79e6e32f85ada6eceab462d7785568dc299f762874248098\
        a3de76bb4520cf0e4b43330c34382d7128e5a3e38fee4b0ecaf3fda3584a7e4e7cd1c2d55fe3e22439aa19b9cffb41110db378a5142f60d18d172cc1\
        82a1a988810d816209c1ce361d31e9686eb763fb55737d0cdc6877fff6689a35655a0d763cba1879f577c6fd934ffb8ae336f7a697b39d21aca3cb02\
        621fbfa7afd3e9bac8caa5216b6c80ea07bd4943cacbc11582aa3deacee87d0c286c5e43389f5404
        """,
        "InvalidinhibitAnyPolicyTest1EE": """
        308203933082027ba003020102020101300d06092a864886f70d01010b0500304d310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311d301b06035504031314696e6869626974416e79506f6c69637930204341301e170d313030313031\
        3038333030305a170d3330313233313038333030305a3066310b3009060355040613025553311f301d060355040a1316546573742043657274696669\
        63617465732032303131313630340603550403132d496e76616c696420696e6869626974416e79506f6c696379204545204365727469666963617465\
        20546573743130820122300d06092a864886f70d01010105000382010f003082010a0282010100b0d5b5c13b627cd5e04bfeffe8e4c1f6749b48a4b0\
        d812e289daccf31d2719d0b0518fbeb566abc93015ead2552e67c3392ae572a80d82e6e8536b9f33fe0ac6b92de08ec8f15ec622e5cc5523921bd0e3\
        ae87a52434dfbff3ca7f177f11bfba995d25adf7a6a5445cdbb5f909f01f2a6336dac08fa21b5f0732b08ec8b6d91039759ea7954ca03a1ac982fcf7\
        0fbff71b3aeb9edf9f12dc9e512caafbc9d1ff35d7f896ce8bd802d96b1932fc916fba51e7ef4bbbfa908d7425759698fadaeb11f5262d1526af1519\
        0b0163b37795faf39b6e6b179ce4595b0b933e1c3f181331db6eee79fa609d9eb1d6e241f98122b621d7ef6303912e2ae88e18f29df2db0203010001\
        a3653063301f0603551d2304183016801418a0a07a6aff6a9d858224cdc32685f8bf8a3706301d0603551d0e0416041404a4b37f0067aee128483e98\
        8d1628f65238fd97300e0603551d0f0101ff0404030204f030110603551d20040a300830060604551d2000300d06092a864886f70d01010b05000382\
        0101004460f79211ed934ee8d35e1a55a9f74e3af4738997ef39f87209b85607a9fbf0ceb5411c578e26d77fd86782a351747dcda1dcf0e4213995b6\
        a16080684c8bd10c388a6d26e4b55690a865a262d4e1324f4f7e2eea6db1954454c2671490069a29fe09a72f78f731fac794852c507454259482cc52\
        80881323471d97582777c584e67b1cdf250a6c2ff51d1b1cc744608c7df2d14144f391427e47080a803aa6b51db76437dbc75177e998f36008d3f943\
        e009abd60bdbc940b5334ce7c53b0264f34744f40356a6f1ad02dc503961e34d3846238491f3f2be6e0eb1f4c3f1d7fb7ae4727a0cbf80f75efef8a9\
        11840fe1b01125a9400be69efd4d6b128df334
        """,
        "ValidinhibitAnyPolicyTest2EE": """
        3082039f30820287a003020102020102300d06092a864886f70d01010b0500304d310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311d301b06035504031314696e6869626974416e79506f6c69637930204341301e170d313030313031\
        3038333030305a170d3330313233313038333030305a3064310b3009060355040613025553311f301d060355040a1316546573742043657274696669\
        63617465732032303131313430320603550403132b56616c696420696e6869626974416e79506f6c6963792045452043657274696669636174652054\
        6573743230820122300d06092a864886f70d01010105000382010f003082010a0282010100cbd6276365b55708a86f1119de9a01a4e457be0e1e1db6\
        aaaab9562b3281258eada63e7bf919ce09c77b171e493f6852f5b1276d740d8cac73c13c350b0c110461262cb4bcad8fc1e6f6ab652ffc33e97a54fd\
        1b3c770ae12ec6f52f398ec4318aac4e45a472f09bc49d22fdf631994260b1bfad756ba081ca750d5e94475615645c05bb3c0547a53737186448a875\
        02aa5e837aef3bd8a0c5a21ed4a5ae34a5dbf06b1044410a3b15dd44adb5c2b9bb4d2ab8ba1a724db1dbd868e1b4000a6ff7e23ad7d68e26c4840360\
        5ddf64c634982389e96e2b1dfb2628e39817103a2a153b71cfa60fb51efe7738152b1384fd773e3ed5c897fd004fad1045daaccff30203010001a373\
        3071301f0603551d2304183016801418a0a07a6aff6a9d858224cdc32685f8bf8a3706301d0603551d0e04160414cec1260c9fc88a77abab19892774\
        13e55d912cca300e0603551d0f0101ff0404030204f0301f0603551d200418301630060604551d2000300c060a60864801650302013001300d06092a\
        864886f70d01010b050003820101009fcec45a1ae63cd30546b152d954d25d46ffdce3e7c7578b07dd7c568f8a6397f070318ef16ba1c45b2cce3bb4\
        05285f667af08fbfc7adcfd47663db93a46b3eae4132c9a92ccc22aa9c63aaa37b2790bcd5c5ef2b67fb578517f2c55c3ab88758af15b7a74493408d\
        e91b7602491413eecbace4bdda184b5393a9cf2b9edd95ba24f2dfba4d2e111da12addeb3ce9bde99315c4d1f44009995102b4dc8ab31abf948a02e0\
        400efc29ceea398a9355cf491aec2ed05f9edb98742fcdd6c51616f818c659151f2fb634bb0ca54bbef66562cd05169cda6ae7899259348cf3afdd81\
        c2de51e30d1947a701f82fd2a8ded72980dd13a57d9f0ac9b795ae9b4df597
        """,
        "inhibitAnyPolicy1CACert": """
        308203a830820290a00302010202013c300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a304d310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131311d301b06035504031314696e6869626974416e79506f6c6963793120434130820122300d06092a864886f70d01010105000382010f00308201\
        0a0282010100eb306f19975c54401fff9b641857c59c15529ae826f82f3cc650aff67bfa422cdf44513dba71203200b45f350e79805fb150c3facf2f\
        8cb5ba975a1877ff1d07c9e3ef23cbf99a7cb6300d6f43e6e50e481fbb4df9afe8f35261b1bd9b264cbd8d288ac5a14d8461d9d2e2ac198667d629b9\
        5d39aa02c855585d76f5dadc8b36fbfff1524de027923a4f42d6f452a4258d24deb9721d0d49d64ae52f2473b394afb024104197141053d0055f23d2\
        7a32c32c7132544830790da0fcfac49310690a5f38052797c3b84ec9eab2f16f0309194d1f8bdb8b850448ce67c9d8076e98b558983b5dac91b2fe0b\
        62d49ae36e2e788dc7d8e1bf95f63ee8d941265d4f7b0203010001a3819a308197301f0603551d23041830168014e47d5fd15c9586082c05aebe75b6\
        65a7d95da866301d0603551d0e04160414d8a69e279711c38ed41921d720bc9ceda17bf2d3300e0603551d0f0101ff04040302010630170603551d20\
        0410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300c0603551d2404053003800100300d0603551d360101ff04\
        03020101300d06092a864886f70d01010b05000382010100345e2e9d757b776a94a4fb5dab2ef65d333c7b883d74918e4bd5c0d7144f8e1e1f95913f\
        ec33e1f3a2ee85f4002ef1aa97051c8d363465346ae3b60a52a8fce34fb2daaca28b8418abf512b374d1aa505955660bda028e1430865a5dcc2ed945\
        478920466329707471b84e5f0c735d48147fa3d462efff4420e8d40395168c2624edc708a07437bd590ab2915239b82adb7cc94ec6a15bbb3e9a6c5b\
        c310c5415c90e8ae235ce9de981a1d0088a7eca41749a3ea48f50e70e1537f4e37d3153e1d915a872f0ea9ef4f7407f5cab06230c1b85b9f41972d1c\
        26c15dbc4810543bbe8754b881fad00e057beb09759db9491c7f2e1584457581bdf7f678e5b8c856
        """,
        "inhibitAnyPolicy1subCA1Cert": """
        3082038f30820277a003020102020101300d06092a864886f70d01010b0500304d310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311d301b06035504031314696e6869626974416e79506f6c69637931204341301e170d313030313031\
        3038333030305a170d3330313233313038333030305a3051310b3009060355040613025553311f301d060355040a1316546573742043657274696669\
        636174657320323031313121301f06035504031318696e6869626974416e79506f6c696379312073756243413130820122300d06092a864886f70d01\
        010105000382010f003082010a0282010100c95c001a650b6571d56693b368d998cfaad76520299506fe42db8de35a54aafc5ddd1a62af238865731f\
        4b26a674cd2dbe8e557e781e9ff2239eb62959f3c6061f2866d508dba4d72d8a5a1931aff5b5f29c234d45c2f3966b9f84216f822a4371094207d285\
        0600455f431748e81fe0cbe248e9dc9d59b7bc8beb511f7fc541919b12cc6f7149ca263b301a06014c5bb3211503fb239f646ab831cb06ef378429e4\
        097d16b92c32cf5ad0d4a4f490e6ae195cf46718fec05c294b3e234dd6b3057803123170aa9b51a22bf3c97cf88f095d30407be57ca320c579c8e6ee\
        2efa2b7b9f666f00edaac49a3ac4ea8d75e5a96d05d7b0ce44c49a613fc21d1ba0190203010001a3763074301f0603551d23041830168014d8a69e27\
        9711c38ed41921d720bc9ceda17bf2d3301d0603551d0e0416041474a0d558d92b53d22bb0cd5d71c6a1bf43a7c815300e0603551d0f0101ff040403\
        020106300f0603551d130101ff040530030101ff30110603551d20040a300830060604551d2000300d06092a864886f70d01010b0500038201010067\
        cccfbb47bdef8ad2159fabf545d30bc221aff8f472b210cdcabcde008191990c52b68d3acbdde29ade17d65d16bb0ca6a0ede991124fdf8c7b86ac01\
        3d97ee7d7e7accb73f4e774c98b351ae3520990655e4c7400ea310c0c58cf138f12e5aa1283f4201bed2bba3e5b091717a8b2ff104c9b62d9d04b006\
        ae6328aa77fca26ff2a81135231df5af0841f16852bd877b2e431d949596e44bb722a3a33866c86b8966db8aff83b99292d153ad931af6e0a368585d\
        325f75aa61e3b8c566ffc65ed124f1d7c4b252c7b4a81ade1e2ce4e890bff891dc8b2067ffe8a8a986a0446c9f09c225ab0d21487e1e6de8ed12dfad\
        647bd458de659a39334959d1ea421b
        """,
        "inhibitAnyPolicyTest3EE": """
        308203953082027da003020102020101300d06092a864886f70d01010b05003051310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313121301f06035504031318696e6869626974416e79506f6c6963793120737562434131301e170d3130\
        303130313038333030305a170d3330313233313038333030305a305e310b3009060355040613025553311f301d060355040a13165465737420436572\
        7469666963617465732032303131312e302c06035504031325696e6869626974416e79506f6c69637920454520436572746966696361746520546573\
        743330820122300d06092a864886f70d01010105000382010f003082010a0282010100d75cf9e3bfc45190a70a919395c863910e89c9b88d5232bc6e\
        5f4d9b60b4400bf5f0bcb389a43b1fff103c24b7df81a14b63aa9f62605ec95ae93ef4e4c322c3e4bc08dcc2bab1cfe54c220189da0306875fa1da73\
        0534086b83092c49572510a4c32b8454c00536783c378523e991a5054c39b74c17d9db9d4106882e698a2aad350a1a4fd030ae8efb36bdc69d026fec\
        3379a93a856b99ce689c5f78b33c01d50acdacbacf37e5a5697ebb765fe6feeb8ae016ef8f571639dc80b69b2454a978b99a324c4e20cae39245b157\
        1f68c2d5731ddb286d78f2856241e31101084e948acbf14f790332c3daf3148eeddbe9c0a8fd3dd2907862c2cd3d880d706d870203010001a36b3069\
        301f0603551d2304183016801474a0d558d92b53d22bb0cd5d71c6a1bf43a7c815301d0603551d0e04160414a03e5e6d2b0bed0be34f41019df163b5\
        00ddc192300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302013001300d06092a864886f70d01010b0500\
        0382010100c5b168ccc45be2f12ca24fe03a2a5321b4be9420d92c2029eb6f6a330bb9a8b84d6e81ef9777346193ab9bff1dd8adcf373b165bb59cc0\
        7f7e86e4e4b22a7e362cf02db2a5be5fdf3124947800312c0315138a87484c9d0eeeba25445bab942ac84d1fc012cc296c6caca576d2655a4232aafc\
        ec1091949c6496993c571e097afae8241adbbeab66d2ced6d51b1a6b3373672037d1620049821201c5e12e526103e5d355954ca7b53ff1143b2bc95f\
        b56d7b649d4040673529348787339e65ea0024261aa812f305344546fd380868e11aadd40810dacd7d977c14118384c8a13a36184dbf729bf9a0e305\
        66ec492c448265b6debf60dff091480c0b0968aa31
        """,
        "InvalidinhibitAnyPolicyTest4EE": """
        308203973082027fa003020102020102300d06092a864886f70d01010b05003051310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313121301f06035504031318696e6869626974416e79506f6c6963793120737562434131301e170d3130\
        303130313038333030305a170d3330313233313038333030305a3066310b3009060355040613025553311f301d060355040a13165465737420436572\
        7469666963617465732032303131313630340603550403132d496e76616c696420696e6869626974416e79506f6c6963792045452043657274696669\
        6361746520546573743430820122300d06092a864886f70d01010105000382010f003082010a0282010100a3b36f6bac45aa7f81cc846c4c302b4897\
        17bd2b5f4921c9a9795ec65ad518c059b2c5fb089f60547f6353de7b5b1ebbee7e63d77963a3a5a4359865df3546e9e862cd7450d7d20be31d6cb109\
        aea2ac5fd3a5fe20e0dcf6869ec1c7a893e43e99d9802c4cf4a815dd2c4f5e083d5330de16036cd78d8d6eb15e0948ed538b3a6778780913541b4f03\
        4c1d3a6aae5ce4f5a73490e81c65e4b2c5fafac7858a72590b54b8a20ff024e725af4837fbaac1c3a69fb5cbd082c50c97569e2dee9a765f722ee62d\
        1cca296d4d306e088678dca3b3f675fec659e76c6bb060adea250c67a8be100128a82af084d306ff3454483c973779b8f656425f81c987d5461f1302\
        03010001a3653063301f0603551d2304183016801474a0d558d92b53d22bb0cd5d71c6a1bf43a7c815301d0603551d0e041604141224c7b008f53883\
        7e8d8d4f81d30a5e386742b2300e0603551d0f0101ff0404030204f030110603551d20040a300830060604551d2000300d06092a864886f70d01010b\
        05000382010100785b10265556f6772383d30f9019b9b65b2654f80ab257bea734d9f2c5aa21b9fe7fd7b04c080403c1887c3e9e2e8dff5d30f52975\
        499c6438d00c2f1ebcf299666d9975b2afae5952e8ed99fca0bb5ed646b9762e58b5e04bdd0f718314e24ff9f980b8a901a988276f927289e6ea5c3f\
        a31d81c24f46bd0d55f41853097658a40eb7e9adaac2182c832a4772f06dc71a39769007efa075fa8a630e5f74bed32638b619dc30e6134e52750396\
        de1bb71723995a5a3d86f7922a9d630a923d613061e71b3b62dce22dd72274d0ee585e6a0ab9007c92a7d9b548816095e90506b1aebcb4ccccdad5fd\
        3c3108ba5b2322b132ed30c44d6763dad71a87ab7acea4
        """,
        "inhibitAnyPolicy5CACert": """
        308203a830820290a00302010202013d300d06092a864886f70d01010b05003045310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311530130603550403130c547275737420416e63686f72301e170d3130303130313038333030305a17\
        0d3330313233313038333030305a304d310b3009060355040613025553311f301d060355040a13165465737420436572746966696361746573203230\
        3131311d301b06035504031314696e6869626974416e79506f6c6963793520434130820122300d06092a864886f70d01010105000382010f00308201\
        0a0282010100dd480d27a61b2bee9858a0152ee74d0b8fc0f79e7506ed3520ea2051efb417d2c8bfb6d03f1ee8bc38991c0e63edb3b7bd1d62fd51c5\
        80cc6bbab066c965d920ae5f61422a65de66e590990973de1313a020bf57ad9c34aedeb1e1e64758ddb280800b96270b26f2d7348ca6bb2a52d353dc\
        6bdd1ed32ba65a0df25781d7acae3ce26578c405ef90a35b803eb075243beadb0c1be5e713b76819f0085cf652f23c24c0f8713427209a65281d5975\
        69e5a52499ad4e43f1e83a6a8b2b0933203fa5f5866f87fa3d1308f0cbfa70dfb6adfc15d84734bfb5bb295fe6a122c9eeed73aad1c471e4c4e45d15\
        c1b22c9efddbde42d5f04cb7c8c42285970bc7bf79650203010001a3819a308197301f0603551d23041830168014e47d5fd15c9586082c05aebe75b6\
        65a7d95da866301d0603551d0e04160414c02681e769d69d7cf0bdd59daa530e65f99ccb0a300e0603551d0f0101ff04040302010630170603551d20\
        0410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300c0603551d2404053003800100300d0603551d360101ff04\
        03020105300d06092a864886f70d01010b0500038201010086cee63038b3d45d704d73712011db382b20ddfa179f833a8caea93b37c32e8fd5406d06\
        7ef21ec4858426596043858383d7a083e30a29b1d13630e74991bf9c37f127359ffaebd9fc0b5a53f77b0ae15beb2901da4628a309b245963c70e2c5\
        1c83202325e53ad69e955cafae09b3e5d78a4813bf4e9e7fb2cfbce1452d6f01efe912f48e181abbde980128598b0bc33020c39e3b331c21f4465faa\
        63d48719cb9082b0338fcc18c82709e0f6436a10f1668c5c801ff4c943171b55e02c52b8f4b1fd7b5f326b7699dd2b7d4876bd9249bb97aceaca6c91\
        f2ae040602b98d9117cb69bfb61adf0f341a9ff4bfb48aeacc91e8bcc477fc05e4236d6209349029
        """,
        "inhibitAnyPolicy5subCACert": """
        308203a53082028da003020102020101300d06092a864886f70d01010b0500304d310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311d301b06035504031314696e6869626974416e79506f6c69637935204341301e170d313030313031\
        3038333030305a170d3330313233313038333030305a3050310b3009060355040613025553311f301d060355040a1316546573742043657274696669\
        636174657320323031313120301e06035504031317696e6869626974416e79506f6c6963793520737562434130820122300d06092a864886f70d0101\
        0105000382010f003082010a0282010100b9e7ad56dc2d42d968e6b98e86b3755bdf62f88b67fcec0c1f7f19fbccb026f24f397d15c7293da04760ca\
        c1233f98db78abfdb6a9c8c0280b8486fec667682598eb7a9b8c5e614abee98f7a422ed056aee3c01c53fb222ea3419d0ac9d2549f59c12e291652cc\
        78bd33319427887458836f1f704a7f0c96698f132ee790cdacd9bbfa7130a619d2c4b72e36fab958ee34aca0432ca54438ea29a773a4f9bb1a9ae556\
        0e4b9caab913466122b375aa5d7bf4260b21eb887d48223ed1b8dec23950a69ba729f8f4ba9642353646a1d58a7f9a8db8470971540f25d4f6fef7e4\
        9bf19a4df96463bc8691cd95af4b402579224bac24d65ac628c2c8cd0cd26d5cdb0203010001a3818c308189301f0603551d23041830168014c02681\
        e769d69d7cf0bdd59daa530e65f99ccb0a301d0603551d0e041604146c99a9b605ebbe7049364c589a22e81488852fdb300e0603551d0f0101ff0404\
        0302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d0603551d360101ff04030201\
        01300d06092a864886f70d01010b0500038201010077908691dae96cc60ae8d5e06d2d379101710219a09e963a694da3edde116adbe4912547a7935f\
        0f3a28c90f68cb3ddc99f5f973bdef37e520c6ab2dfa5738ff08e73668829bf6cb8f5a50f3dc1d3911ca8222d4d879cb69391040ec1273397cc6a84a\
        ec04e4d198080a6330c4cc6171e9fdd2ee1227044fa7474819f22205412f9e7b2de4ba6ef4468f00762faec5e7d6460aca5584151a06108db44c9dfa\
        d02393605e93c0547e86c7e470860bd827b0b6486a5b4bdc93cdd982a2256c8ee64d271b2cb8d58c56e5763277386b296979567153c010ff53e355e3\
        faf38a6a00f007133581a38987c638b842054b6780639faacf35c49db4c6e20542109cf24c
        """,
        "inhibitAnyPolicy5subsubCACert": """
        3082039a30820282a003020102020101300d06092a864886f70d01010b05003050310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313120301e06035504031317696e6869626974416e79506f6c69637935207375624341301e170d313030\
        3130313038333030305a170d3330313233313038333030305a3053310b3009060355040613025553311f301d060355040a1316546573742043657274\
        69666963617465732032303131312330210603550403131a696e6869626974416e79506f6c6963793520737562737562434130820122300d06092a86\
        4886f70d01010105000382010f003082010a0282010100c24465fe21d2de5e5bba58e3b55e180e806a9df6fb7cbc687d91a789909bd8fb58693cf8f9\
        5335f3d76e6da2fc79a08b27c65974fccefa989529373ebb5bfa9e83e1640476bbabe72da1979f2f3cac58117abf54a44597242ae8dd8c22c7c3aaa8\
        c526ee38a442dfe63fa37ddd901f7009c023c560b549902100aec4d8f91f4a1e693c4f706805104cedc28c9b943cfc1f7e1dd6155e766a1851d7c45f\
        10c24fb0815073d6f8d21125933e2fb992e44f804ffc722e148305e6ecde85c506b380d45d0d30c507acafed00542703339475091f52dd668625444c\
        b8292243b59679f82f936758900a04d1fd26c0ca3b9d71e98f40f42c55c21525e5352f2e5745e50203010001a37c307a301f0603551d230418301680\
        146c99a9b605ebbe7049364c589a22e81488852fdb301d0603551d0e0416041431e13ffc626e8065cda97910002b6e895ae805c3300e0603551d0f01\
        01ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d06092a864886f70d\
        01010b050003820101005c4fb166bad6fe603c2b998d5e023f96a847d7374709d78306f582282879a91b584d212b2e8775986b72986dfa94a87873ad\
        b1a6272049b694cecc382e2fcefb553137b7be3fcf4f0c78e3218adc8c52458b37b567ac72244025d7c9ac807152980ebda6d335d236ffb822f0a724\
        5912c2a68d1a891ae253c5b44c3c0c0fd94410c449d941a06c8b26131b32f21eb2956c4dec1032316a0ec7c1107bb161f5bfa3e6ddc0f1767439eecb\
        753ecd0d2f947c5285aa83f6d6fea1ee25f3baca0703752f6108c4230b99edd6330c85c44dbee3cd0bddb18da62052301eda8fe9cb15b4c415bb65ae\
        800a458f01a8355e5dd433275e98cad13a1f40c65834ec411196
        """,
        "InvalidinhibitAnyPolicyTest5EE": """
        3082039930820281a003020102020101300d06092a864886f70d01010b05003053310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312330210603550403131a696e6869626974416e79506f6c69637935207375627375624341301e170d\
        3130303130313038333030305a170d3330313233313038333030305a3066310b3009060355040613025553311f301d060355040a1316546573742043\
        65727469666963617465732032303131313630340603550403132d496e76616c696420696e6869626974416e79506f6c696379204545204365727469\
        66696361746520546573743530820122300d06092a864886f70d01010105000382010f003082010a0282010100d7de458cdcf6192a6aebf35f270b08\
        d6859a3c36ff4c845a32fb048687f80eeeff9e71d92c710a0879dcc92b30dd2d70a8069f8090aa1623ae51440d73b28e467da9dce4239d0e91c7e6ea\
        153445854a2956b8aab48a212e1d78baf377d20642c33e1b730eeec36239b84ccf59566317a827637a7e9951c2451e7eae9ee0964d132333940caf27\
        beef625143c1f3cad1c259b8e02c1064f3029ddefedd311c5f6679ddda36c3b392b4dfc9dbcfedb843bb08cc1878e15967e526cb7c57e9f0f51874da\
        77769ea9d2861e94ecdd4cca4b9e73fbeb2df3bc7da3ff520cccc3873ba226fede56d5b9c3f75ff01e9809765a8c3ab40fba5cca098bd8466c45bbe9\
        bb0203010001a3653063301f0603551d2304183016801431e13ffc626e8065cda97910002b6e895ae805c3301d0603551d0e04160414edecc502d95e\
        2b9a4e7750777e97003a127b6f94300e0603551d0f0101ff0404030204f030110603551d20040a300830060604551d2000300d06092a864886f70d01\
        010b050003820101002efb1548cf7fe42f268c03043a7b14ccbe87097be046e43c9c79931034ce4e16a97ac4a775432825030f9579426de44fd5aa41\
        cd4b0fb9abd9c62e030264acfb17607bd40b5436d5cdfeae0baf7c15e1d728ca15b3bec734a1503a95804c1f49fb538bce04b365819dac5432625f2b\
        40576ba574e0bb33032806c27324224a8486af8ce51e0db225750ffe7c6d82c0d5a987c5488a5db917678a5ddd57987d187ffbe1022a0590bff6c28e\
        ea3567c43d116c873ae272f7e4ba1594c15291ee14052e993e6710cef9df32da4ae068b7bf81fc6ed4a92acb5d22dfa3814a60cf8f31cde8c695a457\
        e4077430d80d8c598deb589b5c034948d98641958ae30d70a1
        """,
        "inhibitAnyPolicy1subCAIAP5Cert": """
        308203a930820291a003020102020102300d06092a864886f70d01010b0500304d310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311d301b06035504031314696e6869626974416e79506f6c69637931204341301e170d313030313031\
        3038333030305a170d3330313233313038333030305a3054310b3009060355040613025553311f301d060355040a1316546573742043657274696669\
        63617465732032303131312430220603550403131b696e6869626974416e79506f6c696379312073756243414941503530820122300d06092a864886\
        f70d01010105000382010f003082010a0282010100bb5d10ffb7659486dd0e50e84178dbe8b6dd519abd2b53495195192b14f017e2675aba31164994\
        b4260fffab3123fc8b5ab0f8b83b95583c766d8675946a9dac1b9c8a696fa54580a899ae8eb0a1c693577f3481b3ff6e4aca7d4b963d64253bfa5495\
        a10d053ccd62d6a6950b6ddcacec5c2b2543c27a2d2473e278be1f53dccb9f0d8b66bde0705e709fd707d6a5c661ce072979ba31a2f63fe45db59391\
        8c15f8ff3cdb89db1aafdd4dcf5f270e6f22b6d3d2e6830f0c603b12dde94a9fba22b0e7febea4b8668b62b27cf41676ad5fe343892b0d98923ed13e\
        b2371969cbc6bb63fd597bf7658eadaa8fb5db94f53731cf0cd2e205c7674ff6cb5b6e02f50203010001a3818c308189301f0603551d230418301680\
        14d8a69e279711c38ed41921d720bc9ceda17bf2d3301d0603551d0e04160414890454740660b3f7006ea0618e15fbbe52020626300e0603551d0f01\
        01ff04040302010630170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d0603551d360101ff\
        0403020105300d06092a864886f70d01010b0500038201010022cb2ef16ce0c009f69420ef430f6e3aebcff9599c758dbba7b0d6ae8eeff36e83ec0f\
        51dc0575b2a7480917e2b5e32f2bb8b6fa87e1a924c2c9f840a488a4e4256a085b1cb2be58bf084d41f342ffa6d88bf8174db058823168661d0f76c4\
        226dea307447a0ee1c7d0cfa198d9a9f8be3be29356b4b0a339e9eb3d5ccf0cf94eb2defa8a56e7596fba7dc5b18c8cdc273da048a57c174b65c9693\
        d97dd8641a53065857ae900573cf3a4f0bd2e4ba84cdd2d7e964e2e4d849374636ca3a1f7d182b910af90bed8d77da647151d1f93e7243d353cc96b7\
        96029f0d8d592574c04198cfbd71b92f4da4950b35cf9aeb30f990c17859aa08b61de9456a57995eb2
        """,
        "InvalidinhibitAnyPolicyTest6EE": """
        3082039a30820282a003020102020101300d06092a864886f70d01010b05003054310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312430220603550403131b696e6869626974416e79506f6c6963793120737562434149415035301e17\
        0d3130303130313038333030305a170d3330313233313038333030305a3066310b3009060355040613025553311f301d060355040a13165465737420\
        4365727469666963617465732032303131313630340603550403132d496e76616c696420696e6869626974416e79506f6c6963792045452043657274\
        6966696361746520546573743630820122300d06092a864886f70d01010105000382010f003082010a0282010100c414255949251ebb9dbb511d6dc3\
        eafccaf8704e5e1e52d3ded931010f71ed7bd2589b2a04622deb2a102f5f369ce5b3ca4d54fc3139c64e81a1deb355e5cdd0e46dfe13557ba9adf270\
        72f1d3e8a59fcc87a1528a542e2841fe826e31adbcf4cd2a545852d17021ccb47c28fccd8f2a847b0e60db4bb8bafa431b64d038ee104202c9f27404\
        b50b924ec00f2bc13a774b038e0b072ce1844e8ad54a08d6ef3488a76459d5d371f001069b797bb4297ec619332a5ecc7b65b6a97260f88cb5ec9979\
        d08934ba3dfcc99694b742cdb9d74441aa99546c21fb5f6e65d6e3f300fa4201dc17cb1404b78e1db2abb08f15686bc7487822056f1d1962e9eeb113\
        42a90203010001a3653063301f0603551d23041830168014890454740660b3f7006ea0618e15fbbe52020626301d0603551d0e041604140397f0bf9b\
        549651d1bd2102ed5485c144ccec4c300e0603551d0f0101ff0404030204f030110603551d20040a300830060604551d2000300d06092a864886f70d\
        01010b05000382010100515d7eff08c039c6af0c55743aa5307cf67f3edd64e9e930f457e6c95e133b34ab5d58269556bb65592610eda841682ed67c\
        ec744276478dde4234456b17863fe3e45d5474f2aeddec40e5a43ff8141e79ba05f03a9b6b00b69137fbd5c638f2c4bc1028066d799de1d348d81c99\
        8cc2d5b2af28c3de7ae99a4966c7d3100c34750ed353dff87dab16490ecb0c52bf37d67686a512e5e20976f78c0761c32fda3ca4da21b00f2c9887d7\
        d0044a0a47046cc4e32e310005c64ab4afb2f5cc1d967de9850a00e863c2158dbdbc4a9aabf4fc5cc35c59a4e86de94db03320283f4665f6b50959e1\
        d6bc03bdee1fdcf6a2ac72a687e88e4f0a2e84ebecc2db2b89d3
        """,
        "inhibitAnyPolicy1SelfIssuedCACert": """
        3082039130820279a003020102020103300d06092a864886f70d01010b0500304d310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311d301b06035504031314696e6869626974416e79506f6c69637931204341301e170d313030313031\
        3038333030305a170d3330313233313038333030305a304d310b3009060355040613025553311f301d060355040a1316546573742043657274696669\
        63617465732032303131311d301b06035504031314696e6869626974416e79506f6c6963793120434130820122300d06092a864886f70d0101010500\
        0382010f003082010a0282010100c216ed1f2714e9be86a5f6dfa65bf5f73ac233eb529665d32e906c32676a869ce56926dcd9a30c1ea7627fbce672\
        c804b77822c9f83139aedac25059e59186c3d1a44ce4ebf72d0bfaff055e012276a5e13592d50f7539fe3b6b269348244eaac4d3040207756a929a1e\
        53a30691f5518b9726bae5fdc87f43adf343a81b74bf4a8d93a455d506ad965c3dbcc726ccf485c3942d17eb2260abe1d18f59c51e0ba657a836036e\
        d160c488648e6f039c59aaa791db648b4b0363646b87b97b3fb0263482e0d923ddfd4ffdf7d12ae14f6cd2a0db5919ba262785424e7a9124eacd216c\
        56a3649d62a40dd75ec3f6060b71e090c183959a865e3a8239d60d8f29590203010001a37c307a301f0603551d23041830168014d8a69e279711c38e\
        d41921d720bc9ceda17bf2d3301d0603551d0e0416041440a9c8efb2613495446c618602a90fe641ae5fc6300e0603551d0f0101ff04040302010630\
        170603551d200410300e300c060a60864801650302013001300f0603551d130101ff040530030101ff300d06092a864886f70d01010b050003820101\
        00760f336c4b13af97eb2e233a254b6f24a265b91f31c31afbff4d40622ad0f027f3c046c5a5f5dede717dc1a751291127970124df072043a74978b4\
        f12cd10cc38894cb017ec38b58faebc3758099123a9006ea0238306327ef5496805c3dd4a2d407b0149bb84f703a8e431c2666481ec602c72708c670\
        8f3d1955fbbd11fa65762e0f9a84c2d19e94468a7a9f837bc3822f8999527da7503f43be0936501edfc3d074621a017e0e243fe2649680fe70065861\
        509134a7054b09df763df308aac2b971280df882cc8e55ffaca7aef7926ba37f022fd797a443e79040aadf48c0319701a808a043818de6c030d274fd\
        3a5cbe1a35753fc06ed3ace0853272cc31
        """,
        "inhibitAnyPolicy1subCA2Cert": """
        3082038f30820277a003020102020104300d06092a864886f70d01010b0500304d310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131311d301b06035504031314696e6869626974416e79506f6c69637931204341301e170d313030313031\
        3038333030305a170d3330313233313038333030305a3051310b3009060355040613025553311f301d060355040a1316546573742043657274696669\
        636174657320323031313121301f06035504031318696e6869626974416e79506f6c696379312073756243413230820122300d06092a864886f70d01\
        010105000382010f003082010a0282010100d702996e213fcac4e86bd1c05731618858548fccf1d9f2d1e12c7e624e69d0dda57c358ff75853b4fe82\
        6a604ecd42111fcb35e1b46f70025fc1d7a96f30f0fd2cc7da08bd0f7aa5180e47e926dadbdbb90873757ef1dc1e4061dae680d2bd6d194808e41f4e\
        1b7fe41afcd6378914e40637cec66bb3101299bcb352d6db18f4067fe505af31559d3cd24e8e5b7e1248f89dca40e7ba4e9bacc659d4b0a6c4304008\
        b45d48a882a5ffd2ec91e0f835be51afd0633deef7439986aad77dc15d2064d31adb0a67376989b5da4973d138738e7d4af76bd2e77f2f1f42326dad\
        e13bc18da0e785e9954393e78d352d216b17f9bbcb98b3325293d23e624935fc74110203010001a3763074301f0603551d2304183016801440a9c8ef\
        b2613495446c618602a90fe641ae5fc6301d0603551d0e041604148c05dcdf7e64db62bedb4b51648c6a66d85ca3a3300e0603551d0f0101ff040403\
        020106300f0603551d130101ff040530030101ff30110603551d20040a300830060604551d2000300d06092a864886f70d01010b0500038201010055\
        66e32aeb7db7022d04262720f70938a4fbc558d746f2490012bea303a96baff87f88ab7559b42745130734c8df41ad750eed04890a5dadbfa51e66f9\
        3f05c070105725fe4be8a6f9f6d47f6ef9c46d75a2e06c1079594f326cb2b65d91cb987419a853b423dd14bd15043f0be30ec650bdca4e3269e3face\
        9b8d839e4f3f465a58c226ba627a2ea7bc4e28e6094747f8a28218990b38780f5e3127635555558b01d9a93cec851d83f697ae1918f5f20a37b55263\
        d23dabaec0b8589d5f5619693b850699966f87630ef1424853c3523a2cf2299bbe46f547af4bd72490a499286a60a4e96e0e26ad1198e558ef130499\
        538c0dd34cd9ee035de4efefbcac16
        """,
        "ValidSelfIssuedinhibitAnyPolicyTest7EE": """
        308203a73082028fa003020102020101300d06092a864886f70d01010b05003051310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313121301f06035504031318696e6869626974416e79506f6c6963793120737562434132301e170d3130\
        303130313038333030305a170d3330313233313038333030305a3070310b3009060355040613025553311f301d060355040a13165465737420436572\
        74696669636174657320323031313140303e0603550403133756616c69642053656c662d49737375656420696e6869626974416e79506f6c69637920\
        454520436572746966696361746520546573743730820122300d06092a864886f70d01010105000382010f003082010a0282010100d9f4b8af1130f2\
        c29f9afed7ef69ff038551e7f6929029b370565f1f4bf0e76fd832579a4f21a956802afc1a81b43c5ce65efa80e5ea9dc842b354d2092727c5d67758\
        39a4bec6cec31c17b86ecce6e7a6be557bacf4574c39348de21e0bf83e82d211bafa8724e18f9399784f97e44a6b6fd2fcd48bad78e4d6918e8cb828\
        5157b2ed44912d2af420fe91fba13406da394c13dac813d43110549e19a68e0e399f10321d8c52b33fcaf5f860a581517ca79169f815e8d773f37a19\
        289c7f3b2c0e5787bbecf0f597d0a0cee735b393b25a66f5b5be38d2bfa8f7e17317479e747183ebaa87997a72087272efba2342c1eb31a706c83197\
        17cf90784a31d62a850203010001a36b3069301f0603551d230418301680148c05dcdf7e64db62bedb4b51648c6a66d85ca3a3301d0603551d0e0416\
        0414d9a5a0c5e9b7d1cef64312d74e10935cf3585001300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302\
        013001300d06092a864886f70d01010b050003820101002397cf903f9568ef523d4500db8a0c795e54ba0278f4189fdb54afd642666b7c7b3d25d1ee\
        14ab7bc792cbf40650fe1ee656649df27336cfd294a4adc836568a57b90948ebec930dc3e3c28d903ebbddf25f32458aadcce79ad51528c9e41aa0ca\
        1c13df1926d73765c48b60ec2d8d3a2da6e8d6604456282d2ccc45189f0e04832e12d74a3258532121a89b756ce968de39cb85c33db9befd00580245\
        76fdf5b055c373156f2bfbef2a45720252c9ba1d1fc70e7ce9abe851bb401595b882cb7389b0b3fb6698bc6a104a9e186adbe2600ad81d8534a90818\
        057938805d946420892eb9b358784b2487d5fcae5416dcbc6f53ee5f63ce35d92d5415b298e846
        """,
        "inhibitAnyPolicy1subsubCA2Cert": """
        308203963082027ea003020102020102300d06092a864886f70d01010b05003051310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313121301f06035504031318696e6869626974416e79506f6c6963793120737562434132301e170d3130\
        303130313038333030305a170d3330313233313038333030305a3054310b3009060355040613025553311f301d060355040a13165465737420436572\
        7469666963617465732032303131312430220603550403131b696e6869626974416e79506f6c696379312073756273756243413230820122300d0609\
        2a864886f70d01010105000382010f003082010a0282010100b01ae5d8bdb04e8dd403c325ca818b5eba88e13285d8a650e47c5a62d0405fb300d502\
        8b07e018bb930d4e430126ae6bc3a87512db7542ca81816a7ce7c515a7f53d7724036386b02271d96f4b88c8a10cf1647b9177e8b4eca10dc54340fe\
        8afcabe8c873c9e68a9cc210e7e9599f377928b4d89bc50c15331cdca78ac2a8fdf5da1a6766e4085e18b5d8da709c15f3cfbb431d811c5617fca2a6\
        33457901332fd93013ec7aa1db3037d7a9947263015dabb76d885e5d9331bd9b2051889cf8507545481622efa5454a85c39974467a5b52f251e5d06a\
        efcc2d637f6942744e0a6d2afbfb0e3960c6b1a0f1c9ee229eb1fa8b9157fe48c9720283bd7d46b0730203010001a3763074301f0603551d23041830\
        1680148c05dcdf7e64db62bedb4b51648c6a66d85ca3a3301d0603551d0e04160414117dc09c8a76f94933f7a4814b8e3075953be888300e0603551d\
        0f0101ff040403020106300f0603551d130101ff040530030101ff30110603551d20040a300830060604551d2000300d06092a864886f70d01010b05\
        000382010100b3adcfb0200941f1ac74243c4925624295312081e6a206cde314cc7d893cf342a37a993a1445ccdaadcbf3d5caa62da86623718dfbcd\
        6006434ae2d256d7e58bd6ae73b453b45f915f3e4f8ece54e21b401c5cf62407fc9eb010e2c44173babcc3020d1a34411524474140f6ef9bb80982ec\
        5dfedd332fe6e4f7b916343c11dcee4adb21c280937b67122afe2bfd81aa90189ab6de2296c8df72cfac403c997107761bd5368467befee1785575ce\
        62af3b01189ef28b0152255f0e745275e4df4dd2eaf0c07759847b810940fce8938ef83278a3d89cced198a282718cb765d5e6b0c9d3f6cd596aabf0\
        d9987ac5a9f8b1619b411b349810ee78c62dca941ade
        """,
        "InvalidSelfIssuedinhibitAnyPolicyTest8EE": """
        308203ac30820294a003020102020101300d06092a864886f70d01010b05003054310b3009060355040613025553311f301d060355040a1316546573\
        74204365727469666963617465732032303131312430220603550403131b696e6869626974416e79506f6c6963793120737562737562434132301e17\
        0d3130303130313038333030305a170d3330313233313038333030305a3072310b3009060355040613025553311f301d060355040a13165465737420\
        43657274696669636174657320323031313142304006035504031339496e76616c69642053656c662d49737375656420696e6869626974416e79506f\
        6c69637920454520436572746966696361746520546573743830820122300d06092a864886f70d01010105000382010f003082010a0282010100dac6\
        5e1f02fa7d8b9455e92d9b0e26004810bd1c60199c3ab68b29eed4be0da125cf400fcaffcfc5879954254aae01f25e5214735e45f67cd01127be7a6c\
        4d8c8b17c00d570b46e4e4ffb58a9a26775aee78d89e330b84c911f151d369ea656976af1634007ac206fc95c3cc7a57e14dc5cdc2e8df68d7df4265\
        d2dd70492560b9f498ccf9b3bcde2c9ef1be2bf53ac08c16d598fe6f30d37fe5853532f6296fa312bed7f177d68bb82a35469676a92c91102404cd27\
        0b28ae46211ef5b16e942a1d631109076a492b07635c2c5d1ed252dc58b03aaf3aa0e5e0bd386841d1e0c5b02dec958246ac320d79a2d5c2cb1b9b22\
        a062b000a0dc1358edb8bf44a7650203010001a36b3069301f0603551d23041830168014117dc09c8a76f94933f7a4814b8e3075953be888301d0603\
        551d0e041604149fe732f5926687b5212843cb91187f39d7d8e33e300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a6086\
        4801650302013001300d06092a864886f70d01010b0500038201010098ebd36afeaa6e2af971bfa03a2c47ecdf6a43f4a5c0c6570c0bc07a8757a8ba\
        85fdf688e0dd4f2ecdfb719f075bce7562751ca253f136d770cff3c98ca096fc3dad701675e6937992c4c5169abc1fa42e5200c9cc57165e204ac944\
        a9bc671a5ec537804df0301afb85ad1f05b415fdd4d304db48d301c78c7bb24bcfffd64ef10965c3de15edd0300540f06d52f5f39b49b0923cee5317\
        52ac4c76b0421a86b496a4b523c6450985d5d1338279e4c8aee498ac036ef1e1d126588719be3e48067dc55585aaca80272aabb3ea491c59b8fbbabf\
        61d05e56357bd234e337e47e27187e9e88efdc29f997d0e61bcc50673738437413b1dec3a666f9d7e37e37b6
        """,
        "inhibitAnyPolicy1SelfIssuedsubCA2Cert": """
        308203933082027ba003020102020103300d06092a864886f70d01010b05003051310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313121301f06035504031318696e6869626974416e79506f6c6963793120737562434132301e170d3130\
        303130313038333030305a170d3330313233313038333030305a3051310b3009060355040613025553311f301d060355040a13165465737420436572\
        74696669636174657320323031313121301f06035504031318696e6869626974416e79506f6c696379312073756243413230820122300d06092a8648\
        86f70d01010105000382010f003082010a028201010092405687eb55f1ece39b972b3e0f8099111ec80bd59e1edacc5f6360e8a974bd49a608e96206\
        97c51a51a5aed86744c3ca204e8dc952b248ddf6c305126cf9a185bc14da4e31fd42e2fc10a5c31e830c4d4a51cb5f37c12eb06d928a1d2e360b18c1\
        1d1e333262e19c2905a3b2040b60ac831093cd43bd17c0e76964362eea134e30fa3bc3ce9d32dac28a9c8a8a90cefa4663f91822dad81aae37952038\
        cdac53a07156ad14aa98c853923a868403e98de9a852d3ca8417dc330e474933f56562545197d7947dce0ae2b38bbf9d93fffb255ce63c64883f4459\
        2986356e3dd78d24b4ff45656c9046f2d3a10194f60cabf33083e9bc230325e116e396c1358b0203010001a3763074301f0603551d23041830168014\
        8c05dcdf7e64db62bedb4b51648c6a66d85ca3a3301d0603551d0e04160414c9cc3ffa5bf0a1dad5370c9bce98c67a892bd5eb300e0603551d0f0101\
        ff040403020106300f0603551d130101ff040530030101ff30110603551d20040a300830060604551d2000300d06092a864886f70d01010b05000382\
        010100d52edd25ccebd50ce5ccbf6d5ee78f21e588116f94d15ed5dc800c244cb87a8d41eefe6e1d277109ffb8b324f2a5d07aadb3549a82b5711a75\
        0a10f2b90e187a2aa3d791d50ff6a7675268df32a77ebf0a92554f1208a8b544d2015efc69827596209a64e04f2b69fcbe8497d1a9ed20624b20b5ff\
        1712568a3a633844676290fec1049605c4a27e8d97617a6513f803fc7ab26958c697579c2a1da3e1b7f8592e8ffd0b16d61f7949f38af63edab4a7af\
        82a58a63494678f4bcf4da08c901df86b5d8db9bf89f044c88607c775ce3ce5a4e56c90596bbe526ef535bea903ec03764b891050663d421215359f9\
        c747bde0aecbcc428bd3be7dc61575673c5ca8
        """,
        "ValidSelfIssuedinhibitAnyPolicyTest9EE": """
        308203a73082028fa003020102020104300d06092a864886f70d01010b05003051310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313121301f06035504031318696e6869626974416e79506f6c6963793120737562434132301e170d3130\
        303130313038333030305a170d3330313233313038333030305a3070310b3009060355040613025553311f301d060355040a13165465737420436572\
        74696669636174657320323031313140303e0603550403133756616c69642053656c662d49737375656420696e6869626974416e79506f6c69637920\
        454520436572746966696361746520546573743930820122300d06092a864886f70d01010105000382010f003082010a0282010100d25a4f81c55220\
        db6df0becdb0791d8b489dd61255676898deae06393d4256229be2deb86bdfa35c32d0a22932b0b5e2b482312fb82d5588ff120ef0b71758cfc75989\
        51e0af2cefb29125821e7a31a388ddb605141456b33244281267fca36b3cc6e19a6fe31ed5bc8c9e535c7aa3c3deaee771e9d9ba661e95e579d02073\
        e33af3ebcadd4f5fe245ddc2b52910cd7135e45071e955458a67d8e1bf06b31ff3ac2390b6beeebb1c252a58d56489dec95dcec6d93cfbd12e617324\
        62283da5948c54c5359ec706feaa0f8f7e69fdf76eb1ef8a46918cd8ddc479b263302e16288ef7d6691e9c8e6b45238f048c222cf122e25620757fc3\
        7ea5418983b6cf75970203010001a36b3069301f0603551d23041830168014c9cc3ffa5bf0a1dad5370c9bce98c67a892bd5eb301d0603551d0e0416\
        0414e53ad5baa99913d5f4aa96fbdd3879ffd07b256d300e0603551d0f0101ff0404030204f030170603551d200410300e300c060a60864801650302\
        013001300d06092a864886f70d01010b0500038201010030d97728a83705c33edc0676311bb984be1a13aa718b3abc45f785e94e500de3d05461f98d\
        89017f9a65a8fdf035d98e41c0e05c030b3b7430741f8dbcba1b6a601182c6e8730e4217cb75f8cef34ee4fe5776b3b0a1e975fb37e2e211f714428b\
        4268048c9cb63cddacf8992a64da713faef4feda69e70c01d432cdd9b11ce8001194de6dcbfa6f49deec541497a3a15a60ee944a7e0593f9b6b68599\
        ac28c66406422484d6c23c0b8d02a8d7d140442fe250d310df9b08b381223fc6cbfe4e477006555c408ae3d3a0afa83d954f7063db30c7952e770f3f\
        d8eb2d45ee2f4d0170f7d0daaba4fee0fd5508a4cc917a9f73b911def7b2f12d73f3c97a18ee4c
        """,
        "InvalidSelfIssuedinhibitAnyPolicyTest10EE": """
        308203933082027ba003020102020105300d06092a864886f70d01010b05003051310b3009060355040613025553311f301d060355040a1316546573\
        742043657274696669636174657320323031313121301f06035504031318696e6869626974416e79506f6c6963793120737562434132301e170d3130\
        303130313038333030305a170d3330313233313038333030305a3051310b3009060355040613025553311f301d060355040a13165465737420436572\
        74696669636174657320323031313121301f06035504031318696e6869626974416e79506f6c696379312073756243413230820122300d06092a8648\
        86f70d01010105000382010f003082010a0282010100b17860adcb5ad262060525e539f79dfc0b17af5af11ce8a254f2c9a1fe002e469e990d5030bc\
        31a7bc8c5d2b444aef283943807987158ac45e867a44e0acab1da6d0f09870cd1a49ce4836dd337dcd15fd28c1f0f122b6822c0d304d5901e8581cac\
        30a744bcf70f8046d0ea0fc8f4032ea3610d02edc900afe49854fbcb93f802e937a700332bd78cfea895552a0aeb6ca43767bdd01feffd6f0ca76075\
        a122e46eb52afa965d1b40a596a3f0f23680ebf191b6d5a2388356d4c111761c985c865af47ae1135bc740d0564fd64db34cfc597952c74a927b905f\
        6510ba53803b1da81f2a7a7ded7c1c7e0ccb11955e473abcc9d85d2b260bfc6210eac901034d0203010001a3763074301f0603551d23041830168014\
        8c05dcdf7e64db62bedb4b51648c6a66d85ca3a3301d0603551d0e04160414d7aae3ec788ed308b5d924c44fa98d46911a3892300f0603551d130101\
        ff040530030101ff30110603551d20040a300830060604551d2000300e0603551d0f0101ff0404030201f6300d06092a864886f70d01010b05000382\
        010100c3ecd610e676a0ecbba5a93ecf45a7deaf72834e96365bf9e71eb5a8817d14b3ec50a1dcab91d934752a6145e1b063f4f1c5396c8ab6d1ea4a\
        c6e023df87c689e2e31f52a06e01be0707bca641b8de0ce1ee082a76a71411741914e30b959cfa027456786f3f6682ad275bb95c12e104eea9a1717c\
        9f74fcb74bace1ff87b553a374d79176b4b5404887ad72ce6a737a60856206b69c88239d7b3798089bc3aaecb6642a00503a494ba7687ef7a81c6af8\
        06930380b7b5835f495806d986f1d0fd61f34c9acc9ddfeaaefa50713440c1a2ebfd2a77cd8e6da7831bec057889862ccd56f0410c8786cab4139f74\
        c7a910cfa955b4a87b8e8394e27683573bf68a
        """,
    ]
}
