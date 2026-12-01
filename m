Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149370;
	b=b88gz4QbzpiIYHPk+qYdH1UvS8lM3XOlpj92EjzfQlcyehIXVigg6Mwmkws28cfBBQTO
	 NtAd8tjQHAA9e6QYoiWUcEPK/02R1AZFLCVS6Hdsf3VG8TTa74guPlq9+0yCP4ouaovf0
	 +g1vo3qOYmwcqYx/yoD9hHYH1HhE3oQW+mtbO+AFSv34HjaSB0uFd096OagqL9SK6u6Ct
	 aA5q5NH/kZgnCIKSuCGAZAfG3sqkV5Zx6nko1KOU5eYfMLLwtSdDDhTO3paFEAwEone2a
	 vPD8GiCnREEaycgHBJ6zBnwUkTtbV0r+cAt/uU0WfkZE1pq1D7zZz34svQC2k3C3qvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J8yVRCPxlHsrqgDQgn6ohlQRylxun4pmvvIbjU21eyU=;
	b=Z5J+UBbu2m4wXE5DqYI2MY9v6y/keoYk6ByI6fVcLwiXRXuJRiqV+qe60u+ZTHqAxpox
	 vC5Ax5dOpxmEEqGMT3W1+Aa61c0hMwzMNbkvQ2eF1EE2+YCJOsTwnmOdZK1R3xL4Sxx9b
	 vrbQYND9uxcVU4ikfEKF8myUxkby5YTBL7IJpLvGrUdO0zN8R23qzNOXIPh9p4YmkeiA0
	 +4zmTyeSclUquXhKuvs/S3G3x6PYv+xcrIOxHHggAtLVVOvACyKMpErbeWgskyZDKCWxU
	 yyBkitjkf455R/8GnGBgfqontFeVbyVGDmbuBqV8XOLRxxhK/+sq864yJWIAK8R1fhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwCg1VnS;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5317B606A329
	for <mhi@lists.linux.dev>; Tue,  1 Dec 2026 18:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5317B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwCg1VnS
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5365d26ccbdso129659791cf.0
        for <mhi@lists.linux.dev>; Tue, 01 Dec 2026 10:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149369; x=1796754169; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8yVRCPxlHsrqgDQgn6ohlQRylxun4pmvvIbjU21eyU=;
        b=zwCg1VnSxl+5diVm8ldWYoBzULYfPU7QIT0xNR7AS/cikjO4Kzpnj7g0f52KHnE8Om
         zPJwdUC7TxU0+YH/Few5RZgTNybed2Wj0uVWt8DcpjLNdOa4pj1iM97CRX41BJMIfWni
         aK9OHUvu3/ozClZE0q5C4trHmxwVka5n883hhsY31STM5sOzZuD41FMPnAKdxuLFpjpc
         CfbXWg7SxVDR7t8ySTMEi7rUlRAacxezl/bAeBwgRhsgY9tUy1umnpfrMIwOpPd1dUfr
         R4LAUdpu6G4Sm/Tv3E5EA+RWhfCS/0PsSa4bBgKRn/2mhiFIkNxEQunfzDvCU32xuGeU
         bpug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149369; x=1796754169;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8yVRCPxlHsrqgDQgn6ohlQRylxun4pmvvIbjU21eyU=;
        b=DQSzJsNvtu7TFm/BIz2CrsV7OC0E0Tcx9PHOH0+vBEivrJRx4VVirX6ZfoKARyQoOj
         D9igUOxYld8yvIcUUE7Z88QoOOI9ecsp8ppXRI4kz95eADtV/njdivSDOgBqx+8tnWF+
         ZjhDWruWATEAnY32EvbipSaRFpoWJZqItPBxSe2g4+LUThB/EMFbtgx0HZ0wBU2UCG84
         8oNNoMw4cwi3hdhXmQbRLsHiBDMS2xrd8go2c/ezOS7MUeo6UBAg5+2jQW7sgkVtAURS
         4GgoBvydZE3hnp9sjcSQ0+5YYFVZTHy/hZgdIptVRpXts5ybSgyRCIDLL1erKz54wH/n
         q1EQ==
X-Forwarded-Encrypted: i=1; AL+hErGRc79w/il751QHtcVw32wWW8O1XcNHkMMX3TfogTcswlMSqJ0jCsSLnnqeuZCCZAB7ATs=@lists.linux.dev
X-Gm-Message-State: APuU4Z92T8rNZSz4yMJy01oNSCUWezik2SE9tidDh/b/Cm4yuup11SLU
	Edefd4IIzuIDsdxXsn7ugXR25RK8qqOIRnudldLD6Wa26I0X2orxB5yC
X-Gm-Gg: AZFdTZc9BRwDhFRA7LwfA6qI0F6aKIZ8GkXji2D3G2T1iRFeIknsR15wQHc+ar3pUXV
	4GVr+sdmrDJMHsP/pGyfssaJ/eo/XfOjPf09veY2Zcxc2fYpKuz4M4dB6kcKzi63oapmNrqdYYC
	siNEHpvL4RnTzqwUD9E/bS1vqXm9qHZeuY5XkbLwUkvsDgALDcyW1aIowLVV3NKBaBXeAKXSUA1
	X8Oo2X/+NhFWl0LioMQn3HBhaBK3bvvjDhABSTdvvtDxq/IYj485+dtQax+VUDYdKVzNOSqyGIc
	PSCxJwBX62hyiLT4LfgJ0GCXmbRUijexyX0CpNqc8c5NLNNaF8RRvYzmW7hgjDzxwZB8KVKywmx
	bvqoKvMkJIvlHl3I35a2kZyUSJIX+5JVW00pBDzQb7Ml/vZZKvdLiZx11jfUVcBYEgQYnHXfC/Z
	VxOPrblgk+/PF3vVUQABwUd8teilo1ldw8jG+wLCWXyyJAxFJcSkWv1mcGl8i0ivNaym8nXrE+i
	l0sixObAstrM874wq1nXPeOhaUkLa+f+6HUHocdav3NMwZvoXS0y4V7wehw9Sej3ndqQpjelhK0
	3R0hC/rX+oLoYYzQDlDIW2lxSlzHkDAWxZwf6efrSQ+lM+/ge7OpYmhFNa4GiiBsZ25QWJPvRTc
	GLkuZcIGlOnIME0/LtvyGuuUv5d5zI0T584pznzXoxqLk4UctPqM=
X-Received: by 2002:a05:622a:2609:b0:55d:6ac2:ceef with SMTP id d75a77b69052e-55d768a3013mr717896641cf.2.1796149369213;
        Tue, 01 Dec 2026 10:22:49 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm316128391cf.9.2026.12.01.10.22.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:22:48 -0800 (PST)
Message-ID: <9fb61775-edd9-4571-a09b-65d7345e9cf2@gmail.com>
Date: Tue, 1 Dec 2026 13:22:47 -0500
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] bus: mhi: host: pci_generic: Add MBIM-mode config for
 generic SDX65
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, daleyo@gmail.com
References: <20261011-mhi-sdx65-mbim-rfc-v1-1-8089b4d33d5b@gmail.com>
 <179614425365.121678.10359650275079684909.b4-reply@b4>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <179614425365.121678.10359650275079684909.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 11:57 AM, Manivannan Sadhasivam wrote:
> On 2026-10-11 22:35 -0400, Haipeng Lin wrote:
>> The Surface Pro 11 5G carries an SDX65 that enumerates with Qualcomm's
>> generic IDs (17cb:0308, subsystem 17cb:0308) but runs the MBIM-mode
>> firmware it ships with for Windows.

[...]

>>
> 
> We've seen similar issues with Quectel modems [1] [2] as the FW advertises
> generic Qcom IDs but implement the vendor specific config. I'm curious which
> OEM modem you've got on this machine.
> 
> But anyhow, since we started seeing these issues more often now and the OEMs are
> not willing to update the firmware, I'm reluctantly willing to have one more
> matching table for these weirdos. But that matching table should be based on
> DMI, not devicetree. Since almost all laptops are supporting DMI, a DMI match
> table would benefit both DT and ACPI host machines.
> 
> Please let me know if you can spin up a patch for that, otherwise I'll do it
> myself.
> 
> - Mani
> 
> [1] https://lore.kernel.org/mhi/ywase3lkm5iimrzyin5grb3hr36zedsvzs3p2z6z2q6532g3cq@25ibqnpmanvo
> [2] https://lore.kernel.org/mhi/20240708082132.GA5745@thinkpad

Hi Mani,

Thank you for your comment. I can make a v4 using DMI match (I did a
quick test and it could work on my Surface Pro 11 5G).

The BHI OEM PK hash on my device is
  349f6c9a 166f99e7 8b26bbd5 da9c77c4 8f9c9041 cc86e4b2
  baddb71a a8ee3be3 9ed8e04c a85789cb c14d8227 b725ee07

It is the built-in module of the Microsoft Surface Pro 11 (Snapdragon)
5G. Not sure if the Intel variants use the same modem so I will leave
those out of the DMI match patch.

Windows ships and updates the modem firmware (260519-DE-2268f6b-00197)
and over MBIM it reports manufacturer "generic" and model "0".

Thanks,
Haipeng
