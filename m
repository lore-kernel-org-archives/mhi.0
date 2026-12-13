Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129689;
	b=R0U4F9t9ISlKGprWk2pvayniBYCjxuvSLAB6jFQRKIbClCzzTT2y2Y0ReUpceFPJNYkA
	 ZvnvO3KytL5T2lM+gkDWuHNGaM25UUzVYzQ6kPLhKcrk81UCdd2Tjw8VWMkBcIb4amS5f
	 C7t9Opplt/l/mYEg2uj19ZNMwEgaMpdsd2vYWqZwCTcbR45EbIB3RZK1WotClgttDSAZ/
	 zPSK4oTXhNSEmXVDYRcg6TUQT46tNnjeP9V/UviOHVP3e3ELOKxBfzepfVFIVTpBJ7um/
	 hHO3pGPxxWQmJo82FT3d4lUv0tkC/m2Qm7vJN7KWQVahIBluFkjGmFoQijpY05cf8UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3jHD/E5UxoShuOvyUK9bmdz0f9qYxl/sj6g2EsAgITU=;
	b=wHmpwizFI01otVMnOVSWNZkHEOQADSjcDFWxlaxSUcijTO5MZWuTAEiLXXXMKqVtEPN+
	 msrg/wL2tPAvkhB2G2SI5amQuUodtsbIw/u0eyW27MiEaTNIhxQ4PNTWf76KDp1eo2Zfk
	 ma2R3RJLEbGRXdxTg2LzXRjDVakW8gqqhnBs8+tnYQ9R4PFzNEtFG5UP4DBfBMnNspydC
	 Bpz5LOqVo2jtR8sTjr3tu5M7Q4cHFTB9lU+jMaFzsQySu4L4SsTpN95zn5wf7TQWXtGvq
	 48FnEOIhV+TvYfAw8wjuhIdhHJ/KhzrKZ0lakF2QihF6JLSEzwIZ5NiOX/j2VNvMlXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSMPush8;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F239606A32C
	for <mhi@lists.linux.dev>; Sun, 13 Dec 2026 02:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F239606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSMPush8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5581467eec.0
        for <mhi@lists.linux.dev>; Sat, 12 Dec 2026 18:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797129688; x=1797734488; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jHD/E5UxoShuOvyUK9bmdz0f9qYxl/sj6g2EsAgITU=;
        b=LSMPush8ctBJLHEIaRfD/UTxfOWwAhxILWjw8HznV1bLpkGvqqRxqfQIW5lkjz6VA5
         /p6uO5UDiM5XkyaABPS2Ymdgwp7r3cpftnR4AhcbpiSdBjC7mugKzZMNm+b+6wmN0fra
         vXRVWPYYReaEUryDyXBReIzgUAQiTyYIMdmjbUZZ7Hl6CiNZRM+1tAj+nOUrpYDbqIoV
         HE2P7SQBYar78g8BhiXzke2GqHR6vt1H4ZI2AvZfB799BD3jSALLkwGoKLSGFjBcA3fQ
         a39mgdNqNIHrWbH01WQ5eZ8QbZPkIBzhw2ba1fdMENEoEoYKdhesEPkSKDr4wzjtHZCA
         kr9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129688; x=1797734488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3jHD/E5UxoShuOvyUK9bmdz0f9qYxl/sj6g2EsAgITU=;
        b=uUbjRHHqNvkQ4xmR//WsogSlEiq6tx557O7dgjpDgNn4lsG0WqtWsZ5NAbsfj+gofZ
         h1HBi7gDWyQammsvx1Szp0zIbsWnYYUHPystCCts9xzd1/W66aIZiO/vPbZIILcSk3Bd
         jWGULhYo2RIcURKcmlQgIOngcPjfK8sO8mW5rJzIhw9jxffS0+JQ9O5Kda77duUMBfmB
         SS5sz22y4qVDFplB+KCZXwQcNsyConz15t8mpI3AisNytLpr31C7ZjBIJKvisFUXYsoN
         KQWnXnAzmL9OkWYGMRAvCIbMc+5tg3bpgb7wF53PMkerce7Xxs0XIilsQQNDKN+W17T9
         GKQw==
X-Forwarded-Encrypted: i=1; AL+hErHLHvtDhsL/W0N/zEtL8ixRhfje3vfAajqS61zAF1KCPGXKdRKq/Xu+1FsVDNZfIzJlLl4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEEfCPT4JJhAw30R2wY3JWZUaHAiG4Mc6Gg3Eb3TxMflb4hEPi9
	KNz+EZ+k/vtq85fwkVIahNowdNrJEj3JNZofXQWLEsJqku7KHoSOVb72
X-Gm-Gg: AZFdTZe4NpOUhLy9WFuOexbXkrbe5l5rthmhLFVrFSHkJj+ZPqZdEIb8a0qjwNcjKqF
	PVpnQKSvFryH0hdS9TDoldqhlegPK+KqxlHlvtyRin88ATzYS8axp54X836uLIqXGPH+694qkf5
	bBX73aeQAX3ZC6UWVl2PaI39ZBih7mx5CqLA/QXUCqWtPh9S50N3ooHyiJhwAPlfURCYy+nU3//
	18e+g7LXCTsN5MfaEg2WvN/FRGQNC/wO7+3reWbuEroMKX7nKSo47DvZPw/m+JD7CDTOnXgdGx0
	chigM792nJhxVl2yncVP1h/QEy220GG2BTdPgh6/H/YDyE+jpg5uuEi40Ezm1qAd961XEsWaMb3
	qe8ZI32hZgmqaYdzoVTB9RXxr7p/FlHKKkx/ekTS3SpeBDv5JoKipiK3TNayC0B7Sn+q9Gm1Rys
	7spfqkEpwf59q1x2S+7iQx8IQYGLzMd2O6V2cnhTzK7W1wCRuH5sqiLY9pYggN4OxKX7rF2NTfZ
	KMQFcTifBxZmmL576939m1ijLDF9RtdbRFbofDLc72/pnDibAIceleqAkfxNYOuVa0yUDJUH7sS
	J9TPvD9iHF27cKtWApdYqzuxdHnfY2qzrQguU9yy9CViiUNRYjPOvmmm35AnJWmU1q4oGYPN5q4
	rGrriHW7VplMfhXYkAzY9RtSwtsbHCE6JD12uRiiS2+nHWOFmsPEP2WeWMsaZiA==
X-Received: by 2002:a05:7301:380b:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-389fc803ef9mr2274159eec.2.1797129688493;
        Sat, 12 Dec 2026 18:41:28 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm22174030eec.6.2026.12.12.18.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:41:27 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: mani@kernel.org
Cc: jeff.hugo@oss.qualcomm.com,
	slark_xiao@163.com,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-pci@vger.kernel.org
Subject: Re: bus: mhi: host: pci_generic: DW5930e does not come back from D3cold on a Latitude 9420
Date: Sun, 13 Dec 2026 11:41:24 +0900
Message-ID: <20261213024124.3949740-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axafv71RtE4Yt4Aq@debian>
References: <20261106141605.2918662-1-sammiee5311@gmail.com> <axafv71RtE4Yt4Aq@debian>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Mani,

On Mon, Dec 07, 2026 at 12:07:27PM +0000, Manivannan Sadhasivam wrote:
> 2f4ddf2bd1ba ACPI: scan: Stop calling acpi_bus_init_power() early
> 5636eebb7bb1 ACPI: PM: Drop parent state update from acpi_device_get_power()
>
> Try reverting them separately and see if it helps. If not, then I'd suggest
> running git bisect to find the real culprit.

Thanks for the pointers. I tried both on v7.4-rc6. Reverting
2f4ddf2bd1ba (together with its fix b91ad39f29ce, which conflicts
otherwise) or 5636eebb7bb1 does not change anything. The first resume
still fails with -22, and the loop repeats about every 58 seconds.

I then looked for a good kernel to start a bisect from, and found none.
Mainline 6.1.193, 6.6.164 and 6.12.121 fail too. On these kernels the
first resume from D3cold after boot works, and the second one fails.
It starts with the same "Unable to change power state from D3cold to
D0, device inaccessible", and about 20 seconds later:

  mhi mhi0: Did not enter M0 state, MHI state: M3, PM state: M3->M0
  mhi-pci-generic 0000:a5:00.0: failed to resume device: -5

The recovery then brings the modem back, it runtime suspends again,
and the failure repeats about every 80 seconds.

The 6.1 kernel runs without DMA remapping and logs no DMAR faults, but
it fails the same way. So the DMAR faults look like a result of the
failure, not its cause.

So this does not look like a regression. It looks like the modem does
not fully come back from D3cold on this machine, as you said. I will
take it to the PCI and ACPI side next, unless you would like me to try
something on the MHI side first.

Tested on the same Latitude 9420, with Claude Code's help.

Best regards,
HyeongJun An
