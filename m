Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798057667;
	b=tIlNCpwLlnxV4Av/aJMdgDpntG7kcM6T2vDBRZZ1wBv0f0MnFdt5xaxqivyT+WhHS9rO
	 ne4jGhizd4XtpJkL283GgffVOsiFN1lb0jeMJN6a4/BhtK+PBCsSgkRzR1xSrSDcWp+H6
	 LJ+gXdsCgLMJDPgEfGPHzI1AXgCjmC0QBpZ6twzd4AFA1+zNom+nreXShZN7NKefaCU/v
	 XYxZJDXGy/ad27iFzAx0nYyXHdzNPQLIwJRvNYA+67dBXFMBb2OBkxnW11Z+hDnj8Ebpc
	 vpCPOwmDT1MFRqcr0p/3gDA3YyXMay20/g7s0MUZvnZ61yXvpfpItT7AlawObdp/69A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
	b=ZDihxkU+KqsoJHdqBUJo3q7j89Yyvb7qQcFmrP9aMNToRlfusepzEppV4vEYwy/oZ2ND
	 OMXePPVP494kXY3ICcKm+7yFqITEVz63i2CZjFKsAGwITSuCMkvarpPTNcVMTGG2ANDxz
	 1E727LpYu8embji134X6AUv9E8CUkEIDNnL76Q7E+A02FTDUeMURh4oK0yiRU7uUDdD9c
	 giamuL3okOmVy+H8XkwXDGFB96VDmcfI3CURTmtJyVK4oC6E4SNZO+Ln4nbUFLUQervfz
	 ++Ic6h/PFu2ACzun+o4NshknfwdPwuMUS5mkTLZZKiOiiwED2NnkkRQAUzd/83mmrjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2mYBgRj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC7E606A31A
	for <linux-sctp@vger.kernel.org>; Wed, 23 Dec 2026 20:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2mYBgRj
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso1223732b3a.0
        for <linux-sctp@vger.kernel.org>; Wed, 23 Dec 2026 12:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798057666; cv=none;
        d=google.com; s=arc-20260327;
        b=HBRtqdO9SLHrEFfGOxTlyTx30yynnpcDunPRw/F5M/LlkMGaO7VG+U1pJC5kVjtHFo
         BrQ/3RdRR9h7jqwZk2jb6U+EUnfQ8wTPuoVu56VcvnsD/jF5x1Sn8bcJ/TyKuDR5WciS
         3EocM6k5HnHjAo8D3gAWuE3y9kYi/ZuBRGZHTdo0rFl9/cCs5m2KcloX2hc1qdtGrVHc
         fxDsdKUahE5DcD6TAB6iyX2fB5VH/605l5HFdL6n1cb3QZkXWchuqi/US8EqQh8S/xTs
         5rAUidZmJkYMb4yBurj1qs03lVeV9qjR6s5s9yjz4jsM5H3e4/w0NAVOE17HJV010rbn
         CIsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        fh=yo324xE4f+QTWE3CfdE4ALplWCjRj0iwqHjVgc54tcs=;
        b=dFZQICUTy46Tp4YZhVsGhIG1+60eLxyf+bOUm8Lc5yjkQUTfKSwp3tpzva82lNbr9q
         v8uI6FbRgAGRxWu8wL3sQGWoW8lBQzj0QIAbtyXJVWye37xMLKVyxuKp+7oCl60O8KFS
         kzjMYjPW8F7PyAHe40NZz8W0m4LZvvubzZPCHytfWNQWpgJjqvWzcKPlc+Sbzu7jkXru
         CZ73YjodAYY5ZS5oqfn0I02fgLqftMxjb+eU/9HCq2p1ytC3/o+/nhxW7qckiy3mD9Ch
         Lq4HljBKdfklcnaF4vMlyaRAcjEFKyKN9iBFTPlIvlW2iLhOqx+7E94/NJJLue6B7waJ
         lokQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057666; x=1798662466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        b=p2mYBgRjuEwgBx4A8+WgmsX6HHTx5PlTPrJss8oh+wsYn27TztzRcB8o47QDioGO/j
         3Ahhxm6258EnwTHpyYtUs2HyOn9eTOHZsAPyeapYHudhmGxVgJZpA9d/R7aN8td7pZ5m
         RXF/LAyAh24JuNq/tYZFOuz/ZT5iAh5skPK78ETBixbqzzBryegA2i63iYjzLhTcbvFC
         lusb/F25FNo6+qlBugAG8OL2DWbBe87/FiJ+gQu3/CGSmUsu55Q64tUsjYN1Wh6tOlfK
         6z6pqoTmc/R1TagYdUD5p5ZHb9XHob9Ife5c/hxP12I5s3d09cVT3+PYkalfTtW8DLzh
         toxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057666; x=1798662466;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        b=OnkSIMLFNMFRpUkRG4ty3tPMe7xvyi+y3d3RE5A8C8mR1q7FceQ0XrZlNVqxXOtrsE
         Q90vgvSSJiHuqDeABTuXNrVU1bjD3hUj84lYmaLlGZOXxr1ju70aRxR2fYaUYXPIKqyp
         wtLp8v/dfg8FNb8peX2uhYA5VkamKhEI+zvAWRP9wNc03wcwD0+Gyw7DM5A0NyCzGa2+
         aMKMg1H0iiRBO+xFwvQUfUYTeGsRDlTQqhv/N67hrSPDiY+qLce+5KYexDNyexPVnZR3
         xyY8VAAdFC/lq/0O26hBDosAv3sruKfIqPrXBgZosj0WVy29u/A1xtkmwaT2ESn218Rf
         o/Ug==
X-Forwarded-Encrypted: i=1; AL+hErHtIe4y3HbJ+ZHeiI8+xbE7qw1lfiolojLdo1ef3Mk3Zze6yrCPQ8vMLNtGOo6EGeU7yF7QI6Edsw4Q@vger.kernel.org
X-Gm-Message-State: AB4q+uEd2d2LV26fl+vsbYmHZOWyV3S9sCWxEpAXw51V9jCa8drDMKU9
	Dl6jQMKD0TH0ArU1CBrxie7AJzDAXpDE/riHCFToieDDuU4FjUKhh2tYzMa6ukRxnKQo0W9Rwlz
	Y2XTZ7RjnBwIpodM3RRaOmnqSS8QCTCn6zGmA8rQ=
X-Gm-Gg: AZFdTZd63gHddq5k/lSkbHwuzVqgVHLhHQGVGSXfoWjprB78wZhH0PpnlzCW38Bx0Bd
	jy8rXx2iuAkngMIwmrmGtQAxxYY2EE04M0OPaGAcSfgDuqPsp4T9gkbMEJ9AhRLJVjFvyOVkvLQ
	UgEerM2iOqDcqR1JX0wHBNtA5cOxJAKPKqsC5NCOvrFk0YIwvWFZezQCm9f2cDcidG7gqNJ9/cu
	HcXIfv//ARhuwSVz7Exd8sLaO8vJrc8IUAw161qBPjOFgMfjQGGgdM1RQ0/T0BBvwSm0UFB2wbh
	C6forTNHFeuSuxSWah9/O802dlEFmwZL7A+S8+7bX+0O6U8n3Mrx7bGVGzRMvh5ZgmYlqBmu5WZ
	LCeHbaQmlwZXbxns2/SpiGKsE/I/85X2fBjYltZOzGVhRx1wWuwQQFVvwmQB/0sdW5TNIVq9En4
	QkyeP31RhFpTcNESsuoP2MXoK26gZglHUsqQhl2q4nFSfJpXPy42K0QpDdcPXci9R2TvAsHnAGY
	PQkS90=
X-Received: by 2002:a05:6a00:2e98:b0:8f2:280c:6b6e with SMTP id
 d2e1a72fcca58-8f274e38675mr6130824b3a.57.1798057666377; Wed, 23 Dec 2026
 12:27:46 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219044738.3926117-1-l1za0.sec@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 23 Dec 2026 15:27:34 -0500
X-Gm-Features: Aa3M54p2Y0bI0Wkz3nn-bR7Byh9yf3LNQlskXsIf03mouN2Uot6UTNNslI97JQ8
Message-ID: <CADvbK_eg5StGe5ryu=42Wx62orfsjvdzySxK-30hpGHjCvFgtg@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: l1za0.sec@gmail.com
Cc: marcelo.leitner@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:47=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The out-of-the-blue chunk scan stops when exactly one chunk header
> remains. A final four-byte COOKIE ACK or SHUTDOWN ACK is consequently
> missed and the packet may receive the wrong response.
>
> Continue when a complete header remains, while still excluding a
> truncated header.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 0ead60804b64 ("sctp: properly validate chunk size in sctp_sf_ootb(=
)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  net/sctp/sm_statefuns.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> index 6a4205d..c319a6e 100644
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -3799,7 +3799,7 @@ enum sctp_disposition sctp_sf_ootb(struct net *net,
>                 }
>
>                 ch =3D (struct sctp_chunkhdr *)ch_end;
> -       } while (ch_end + sizeof(*ch) < skb_tail_pointer(skb));
> +       } while (ch_end + sizeof(*ch) <=3D skb_tail_pointer(skb));
>
>         if (ootb_shut_ack)
>                 return sctp_sf_shut_8_4_5(net, ep, asoc, type, arg, comma=
nds);
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Acked-by: Xin Long <lucien.xin@gmail.com>
