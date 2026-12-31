Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696841;
	b=OhGvSlkuvsK+YWbJjY1a3f1HP7mqT5Y99ycWUoBDdYy6XR2HeJ+Fd+TehBpWfAgzzpzb
	 dtxAe60rTa0rS6f7zJhLE7mJdeNsagUrr/IdPdmYS+h2XgPa/1gFpa/huerw4qxAekKKv
	 tGTvSPdrexSLYpteO/G6JCMBUnEDCPwCIcM5ofLZzeEe+Pf+RhgtBaOlZ2vbClwMFtRPK
	 OR1WtanOWcWYRDlOw9LuAXLkyNangUrdc5mX9ZqCoCiI9Lboku0I6WC0CXs+n9VpPjaql
	 8fn6Fyjuc6YLFo+SmeTrkE+pllruYIf2xyOYUFIaxAofILU+SwIRHXDKDQPVLd31gXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696841;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:From:To:
	 Cc:Subject:X-Priority:X-Mailer:In-Reply-To:References:X-NTES-SC:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=7W32aqSPdj+R44hxZu8n7hGtJhv2eKoiudDpvNdo+u4=;
	b=YpjeYKjfKkkc0+Ft/W8fE2da/JEg/h2MXSiWTliBXdyo4F4UnGHXAXU7CzDZmXgC6IVS
	 e7QxxgiXU1rtUbwcrH7K0r0884bqOgwCW0h7SFl0Zd66xVTvawtN1X0kq8Tz5RXMvOIyd
	 BmcBHyYz5UWc2qORrAkvt7IMMdsda2NWonyUBidP8Fpu8EKY5M3hVChejuRCMjDVdyMiZ
	 I2M5NtX02PbxdlrbGlH1WTNlNLM5QdHAglXUyTCaXnu5s4HiOwjB/i+Tq0eLZFoHRjDWD
	 ji5Cjrkg4tKWwSUv8EAZN2HN7dX3gVMfLkD3ngiazQER5FVIGWNqAt++5mqrIq02UAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="njNIy/8O";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CCE606A31F
	for <mhi@lists.linux.dev>; Thu, 31 Dec 2026 06:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CCE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=njNIy/8O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=7W32aqSPdj+R44hxZu8n7hGtJhv2eKoiudDpvNdo+u4=; b=n
	jNIy/8ODaldT9wJ3PzZxPFhFvi1jMpaRZd410IXGgIhKRCg0lr7YJ5gktejn2lxB
	Z/hdJXhggbfKyOqqF/uPJI7xcnJZRcqXZ2kXz1bdXOyj53ryxOWEvcAquMXAo24H
	bcHW0rHyOHVASLbsK+y8EwHsJWDaLLaC8yo1CYwQI8=
Received: from slark_xiao$163.com (
 [2408:8459:3860:1d65:a0d5:66cd:9858:9880] ) by ajax-webmail-wmsvr-40-129
 (Coremail) ; Thu, 31 Dec 2026 14:00:05 +0800 (CST)
Date: Thu, 31 Dec 2026 14:00:05 +0800 (CST)
From: "Slark Xiao" <slark_xiao@163.com>
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>,
	"Manivannan Sadhasivam" <mani@kernel.org>
Cc: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>,
	ryazanov.s.a@gmail.com, johannes@sipsolutions.net,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
	kuba@kernel.org, pabeni@redhat.com, mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re:Re: [PATCH v3 2/2] net: wwan: mhi: Add network support for
 Foxconn T99W760
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <CAFEp6-1kSMGY0ydJjTvZqB4okXQgcwkvhMni8r-tOMzXyY7P_g@mail.gmail.com>
References: <20251119105615.48295-1-slark_xiao@163.com>
 <20251119105615.48295-3-slark_xiao@163.com>
 <rrqgur5quuejtny576fzr65rtjhvhnprr746kuhgyn6a46jhct@dqstglnjwevx>
 <CAFEp6-18EWK7WWhn4nA=j516pBo397qAWphX5Zt7xq1Hg1nVmw@mail.gmail.com>
 <moob5m5ek4jialx4vbxdkuagrkvvv7ioaqm2yhvei5flrdrzxi@c45te734h3yf>
 <CAFEp6-1kSMGY0ydJjTvZqB4okXQgcwkvhMni8r-tOMzXyY7P_g@mail.gmail.com>
X-NTES-SC: AL_Qu2SCvqSuUAr4ymeZOkckk4WhuY7WcOyuPkg2YZSc8EEiATfwxoqcmRnBln26OCLMyOFijy9ciNf1M9lQaVBeeEFn8ektNOfPuRu50r2fg==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-ID: <40657dc5.4329.1a2caaf2652.Coremail.slark_xiao@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:gSgvCgCnJw5m7zVrv4iNAA--.29575W
X-CM-SenderInfo: xvod2y5b0lt0i6rwjhhfrp/xtbC6AU9oWs172XkzwAA3O
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CgpBdCAyMDI1LTExLTIwIDE1OjQ0OjE0LCAiTG9pYyBQb3VsYWluIiA8bG9pYy5wb3VsYWluQG9z
cy5xdWFsY29tbS5jb20+IHdyb3RlOgo+T24gVGh1LCBOb3YgMjAsIDIwMjUgYXQgNjo0MeKAr0FN
IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaUBrZXJuZWwub3JnPiB3cm90ZToKPj4KPj4gT24g
V2VkLCBOb3YgMTksIDIwMjUgYXQgMDI6MDg6MzNQTSArMDEwMCwgTG9pYyBQb3VsYWluIHdyb3Rl
Ogo+PiA+IE9uIFdlZCwgTm92IDE5LCAyMDI1IGF0IDEyOjI34oCvUE0gRG1pdHJ5IEJhcnlzaGtv
dgo+PiA+IDxkbWl0cnkuYmFyeXNoa292QG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+PiA+ID4K
Pj4gPiA+IE9uIFdlZCwgTm92IDE5LCAyMDI1IGF0IDA2OjU2OjE1UE0gKzA4MDAsIFNsYXJrIFhp
YW8gd3JvdGU6Cj4+ID4gPiA+IFQ5OVc3NjAgaXMgZGVzaWduZWQgYmFzZWQgb24gUXVhbGNvbW0g
U0RYMzUgY2hpcC4gSXQgdXNlIHNpbWlsYXIKPj4gPiA+ID4gYXJjaGl0ZWNodHVyZSB3aXRoIFNE
WDcyL1NEWDc1IGNoaXAuIFNvIHdlIG5lZWQgdG8gYXNzaWduIGluaXRpYWwKPj4gPiA+ID4gbGlu
ayBpZCBmb3IgdGhpcyBkZXZpY2UgdG8gbWFrZSBzdXJlIG5ldHdvcmsgYXZhaWxhYmxlLgo+PiA+
ID4gPgo+PiA+ID4gPiBTaWduZWQtb2ZmLWJ5OiBTbGFyayBYaWFvIDxzbGFya194aWFvQDE2My5j
b20+Cj4+ID4gPiA+IC0tLQo+PiA+ID4gPiAgZHJpdmVycy9uZXQvd3dhbi9taGlfd3dhbl9tYmlt
LmMgfCAzICsrLQo+PiA+ID4gPiAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBk
ZWxldGlvbigtKQo+PiA+ID4gPgo+PiA+ID4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvd3dh
bi9taGlfd3dhbl9tYmltLmMgYi9kcml2ZXJzL25ldC93d2FuL21oaV93d2FuX21iaW0uYwo+PiA+
ID4gPiBpbmRleCBjODE0ZmJkNzU2YTEuLmExNDJhZjU5YTkxZiAxMDA2NDQKPj4gPiA+ID4gLS0t
IGEvZHJpdmVycy9uZXQvd3dhbi9taGlfd3dhbl9tYmltLmMKPj4gPiA+ID4gKysrIGIvZHJpdmVy
cy9uZXQvd3dhbi9taGlfd3dhbl9tYmltLmMKPj4gPiA+ID4gQEAgLTk4LDcgKzk4LDggQEAgc3Rh
dGljIHN0cnVjdCBtaGlfbWJpbV9saW5rICptaGlfbWJpbV9nZXRfbGlua19yY3Uoc3RydWN0IG1o
aV9tYmltX2NvbnRleHQgKm1iaW0KPj4gPiA+ID4gIHN0YXRpYyBpbnQgbWhpX21iaW1fZ2V0X2xp
bmtfbXV4X2lkKHN0cnVjdCBtaGlfY29udHJvbGxlciAqY250cmwpCj4+ID4gPiA+ICB7Cj4+ID4g
PiA+ICAgICAgIGlmIChzdHJjbXAoY250cmwtPm5hbWUsICJmb3hjb25uLWR3NTkzNGUiKSA9PSAw
IHx8Cj4+ID4gPiA+IC0gICAgICAgICBzdHJjbXAoY250cmwtPm5hbWUsICJmb3hjb25uLXQ5OXc1
MTUiKSA9PSAwKQo+PiA+ID4gPiArICAgICAgICAgc3RyY21wKGNudHJsLT5uYW1lLCAiZm94Y29u
bi10OTl3NTE1IikgPT0gMCB8fAo+PiA+ID4gPiArICAgICAgICAgc3RyY21wKGNudHJsLT5uYW1l
LCAiZm94Y29ubi10OTl3NzYwIikgPT0gMCkKPj4gPiA+Cj4+ID4gPiBDYW4gd2UgcmVwbGFjZSB0
aGlzIGxpc3Qgb2Ygc3RyaW5jIGNvbXBhcmlzb25zIHdpdGggc29tZSBraW5kIG9mIGRldmljZQo+
PiA+ID4gZGF0YSwgYmVpbmcgc2V0IGluIHRoZSBtaGktcGNpLWdlbmVyaWMgZHJpdmVyPwo+PiA+
Cj4+ID4gSWYgd2UgbW92ZSB0aGlzIE1CSU0tc3BlY2lmaWMgaW5mb3JtYXRpb24gaW50byBtaGkt
cGNpLWdlbmVyaWMsIHdlCj4+ID4gc2hvdWxkIGNvbnNpZGVyIHVzaW5nIGEgc29mdHdhcmUgbm9k
ZSAoZS5nLiB2aWEKPj4gPiBkZXZpY2VfYWRkX3NvZnR3YXJlX25vZGUpIHNvIHRoYXQgdGhlc2Ug
cHJvcGVydGllcyBjYW4gYmUgYWNjZXNzZWQKPj4gPiB0aHJvdWdoIHRoZSBnZW5lcmljIGRldmlj
ZS1wcm9wZXJ0eSBBUEkuCj4+ID4KPj4KPj4gTUhJIGhhcyB0byBidXNpbmVzcyBpbiBkZWFsaW5n
IHdpdGggTUJJTSBzcGVjaWZpYyBpbmZvcm1hdGlvbiBhcyB3ZSBhbHJlYWR5Cj4+IGNvbmNsdWRl
ZC4gU28gaXQgc2hvdWxkIGJlIGhhbmRsZWQgd2l0aGluIHRoZSBXV0FOIHN1YnN5c3RlbS4KPgo+
aXQgZG9lc27igJl0IG1ha2Ugc2Vuc2UgdG8gaW5jbHVkZSBNQklNLXNwZWNpZmljIGZpZWxkcyBp
biBhIGdlbmVyaWMgTUhJCj5zdHJ1Y3R1cmUuIEhvd2V2ZXIsIGF0dGFjaGluZyBmd25vZGUgcHJv
cGVydGllcyBjb3VsZCBiZSByZWFzb25hYmxlCj5zaW5jZSB0aGUgTUhJIFBDSSBkcml2ZXIgaXMg
cmVzcG9uc2libGUgZm9yIGRldmljZSBlbnVtZXJhdGlvbiwgYW5kCj50aGF0IHdvdWxkIGtlZXAg
ZGV2aWNlIG1vZGVsIHNwZWNpZmljIGhhbmRsaW5nIGZ1bGx5IGNvdmVyZWQgaW4gdGhhdAo+ZHJp
dmVyLgo+Cj5JdOKAmXMgZmluZSB0byBrZWVwIGRldmljZS1zcGVjaWZpYyBoYW5kbGluZyB3aXRo
aW4gV1dBTi9NQklNLiBIb3dldmVyLAo+bmV4dCB0aW1lLCBwbGVhc2UgaW50cm9kdWNlIGEgZGVk
aWNhdGVkIGRldmljZSBkYXRhIHN0cnVjdHVyZSBmb3IgdGhlCj5tdXgtaWQgaW5zdGVhZCBvZiBh
ZGRpbmcgYW5vdGhlciBzdHJjbXAuCj4KPlJlZ2FyZHMsCj5Mb2ljCgpIaSBMb2ljLCBNYW5pLApE
byB5b3UgcmVtZW1iZXIgdGhpcyB0b3BpYz8KQ3VycmVudGx5IHdlIGhhdmUgMyBzdHJjbXAgc2Vu
dGVuY2VzIGZvciBzdWNoIGNvbXBhcmlzb24gcmVxdWlyZW1lbnQuCkFuZCBub3cgd2UgaGF2ZSBh
IG5ldyBkZXZpY2UgYmFzZWQgb24gU0RYODEgY2hpcCwgaXQgbmVlZHMgc3VjaCBhCk1VWCBJRCBz
ZXR0aW5ncyBhcyB3ZWxsLiBJdCdzIG5vdCByZWNvbW1lbmRlZCB0byBhZGQgYSBuZXcgc3RyY21w
CmluZGVlZC4KClJlZmVyIHRvIHByZXZpb3VzIG9waW5pb24gb2YgTG9pYyBhbmQgTWFuaSAsIHBs
ZWFzZSBoZWxwIGRvIGEgZmluYWwgZGVjaXNpb24KYWJvdXQgaG93IHRvIG9wdGltaXplIGl0LiBP
ciB3ZSBjYW4gZGlzY3VzcyBpdCBoZXJlIGluIHRoaXMgdGhyZWFkLiAKClRoYW5rcwo=
