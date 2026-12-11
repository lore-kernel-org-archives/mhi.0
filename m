Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991540;
	b=TzTg/L4cshpAGiCL3rxGnjA8M1mHHFxzmk2C4alwvflWguynyzlX37EHcgG5uoJa7uSW
	 6n4sZ3bd007Jc369Ns7MKWr/cuaaluzQWURyTos3FNy33uIVFWJqzss1xXtvdLfKTzH02
	 XKiFZS2iAEIomPNhTavi7lyZuBoCLnp0yinlZPPaOn9iHKdn9V4n/wxx2fAfUNS3YpUgG
	 4304oG+HWGk1V1JAmXQxu0RS4RYe94yOrkghlALzubwZdQqmBCs17nJ9mcgMbqjivknxI
	 frfV7sRjY/nwbvjWvkAjL2X9FZxVQ2IvuJCMD6IG8P2bYPKEhfL+3W6Qg2r4P2Y4Leg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991540;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jYV9Ix5Pf8CxsEU+kq1657lPpql98U3yRZh852JblPI=;
	b=oG4g8HrC0SgdQOJqkx1TrxiJRARnqr0FkkGSa6QWm6L3WKaCGAeLKni0vORKEnsRL0kQ
	 NWykg47uG93Dpmmk8U+6ZypdL3z3ichLeCC8Awj70CN4IA5mRAmR7MTGtWZ57K3t130dG
	 AgWF/vQi1jvI0vXyDuuPqlj74ZuPtExvj8ARnuwXEPn4OSE4LVeTsd8NWJmvSVEerKcn1
	 JN/3BYWw8FL369W5q1jZE+dowza8t3LLsNuxIfNjwX+mn2vzOhwNTNQia59vRAN5uDezi
	 KEzcfVaBiGoEaq2JtrNjgoePBEd7fnVzmQSBgX+dtdtdD03Q87/R4COosHAOt5a7Ozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dawidwrobel.com;
	spf=pass smtp.mailfrom=dawidwrobel.com;
	arc=none smtp.remote-ip=109.224.244.120
Received: from mail-244120.protonmail.ch (mail-244120.protonmail.ch [109.224.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87882606A32E
	for <mhi@lists.linux.dev>; Fri, 11 Dec 2026 12:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87882606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dawidwrobel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dawidwrobel.com;
	s=protonmail2; t=1796991534; x=1797250734;
	bh=jYV9Ix5Pf8CxsEU+kq1657lPpql98U3yRZh852JblPI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Ibc65s6LoTK+S2kmDqjcZTxJFlQf02fir8xvcNUKaxmuvYW7MLa9chrjMsCXYGnmr
	 0fpPbxbfBJGEbj6+grIyg1q5ADnHOHA56lgjorzuWQ4o7+Au0Pb2fxneNelaJu5T9C
	 8jAuzvGnzuJrsa8aDzbOeDuH2AfLcIo+AeaWSSrXMkzuDqEEoMy+deK2CLVssg+QUW
	 FOvptfEvRqAflgjr8508VDHDts23bySdqtUHrrxIGNk4HAK1B6qORUo1moCZhaCrtS
	 0cwlH7iwIIi0jzWNqizGDLvnDp0P0FYE3oquY1dkn3nZ5WvSmueaWolkpwO4Eziwkf
	 +toQmqa9myr6g==
Date: Fri, 11 Dec 2026 12:18:49 +0000
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Manivannan Sadhasivam <mani@kernel.org>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>
From: Dawid Wrobel <me@dawidwrobel.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Kishore Batta <kishore.batta@oss.qualcomm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>, Chris Lew <christopher.lew@oss.qualcomm.com>, Daniel J Blueman <daniel@quora.org>, Sergey Ryazanov <ryazanov.s.a@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected flashless SDX55M profile
Message-ID: <f950efeb-168f-4808-a854-f2912bffc92f@dawidwrobel.com>
In-Reply-To: <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com> <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com> <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
Feedback-ID: 173987960:user:proton
X-Pm-Message-ID: dc1f401f9b4404e525fc0642f64875b5b047e29c
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 11.12.2026 11:31, Konrad Dybcio wrote:

> Can we not discern them by the fact that the flashless one requests
> more images then? (i.e. runtime detection, no dt flag)

I think we learn about that too late, i.e. it shows its flashless nature
after sbl1, when it sends a Sahara HELLO, but for that to happen,
pci_generic first needs to set the SAHARA channels, etc.

--=20
Regards,
Dawid

