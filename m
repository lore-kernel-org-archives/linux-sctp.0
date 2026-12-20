Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751557;
	b=K4EmKhsn8SKQpZCCyTsfoDwCoSkkchOciC5UV14zigVjQRMlL6K7KZdCTemmz4C40/Io
	 BsySByjMDl2IunGLV8v1bRBnq0UJtNE55+dVU8oPIwXye+R7UwU9msQR2ztev3K9JcHJj
	 IK08n+408QPebNER0E7mV0de8p3CXqiDDl9jzT+Akk+FTFgFJnbQf1aNhPeVoMB1Hp9gM
	 GDgCHdfur2uhFhnr53XyU6pLepu4zv+fLqWEZm+8WpqtUhBzjchEtkFp8ev/Wr7KNujCb
	 uATJgXxofsFlyqg6Dq4ABQbe9KDpMmSeGtd9AkctqqFFTdAG+CrGcE2YK8EyS5VA6lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
	b=1u5OJF/RsEnsEBFaB9MDMXAjSaHMzp+jQwnw6zI0LFMIeK/lOYauVKwyFjCAmtPKmgw5
	 ys0nQ3AXDP2+X+x70I44KS+C/TtizuREsXmzBrpcOprl1gOpC73EOkwVHwNE3qUX/ZFnD
	 Myf3VWFe5PcRIVHLrSXTzpPeiOsrj/7zETyYJAHbvNna654gVS7Qv80ntHl64vustcYMp
	 s9U5tNI4TN5HoTgYHtZwR76kQdiJsuuNW3VtBvWXOTOg7awPPsb+AhuTGi1eb3Pa5vgmH
	 7UsYSmX6ijjXEJiw9vKLTc6oidel+e9wDK7i6ozuvr71NjTd3radWFZWfFC77k4u8mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlnVYemr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D51606A325
	for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 07:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D51606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlnVYemr
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d2817e9cso11570897b3.1
        for <linux-sctp@vger.kernel.org>; Sat, 19 Dec 2026 23:25:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751556; cv=none;
        d=google.com; s=arc-20260327;
        b=l06IMImJyA17v43oDfnE8L17lQVOQgSgGEg1ero3kDoMuOsIFU28Nz3hIR1MxT1OAr
         E9OjOEaEjYufYZGq7tMG/G8ueOIBTEruFs2e/+pjBS+EXxprEJUq7QEE9Sk7rdD5lf0V
         6Yj6C6Y1RxSDw8x8/VcAW/PSNWPEne20cgq08DT29G7vyr8sTANwUhZDJnxG2dCPzVA7
         nQ1yGiJZMN4MTg7rbcDBDW0kMW1JUcMYBZRrCUtfqRCX7YCe6qKJUDqEZmtP2MwDmV+z
         QXlTeT/IySmg8r7Q/2US1qzTL3Go79/hZ/vabNnmbdXsdXSE/duSxRRZg4QxtPLoJ/SA
         wNrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        fh=E9Pd1lVmAnd0ihYvTGFECDVTVCoSrcCgEr8AsmPf7hM=;
        b=f4fNMlpdhqQbdZZyCEYw3jaFWy1tC2826JmkZ97RF13PlvYhUY2lZK7V22Zk8fS5km
         686+skmMORGcJd4CAYqLW5q2mZfDupqXMBGBXqzYHrpDIM0Bvz4Tze8+9CG0eYWXz8Ht
         mvLYe/2EPAufdbQJkq4BCsD2rxVIqHOyGcpNpI7Sg/uFQhwzbbVxXEpeSQnwy0g8SytT
         kWt6wCkjOGrOKBSf7ZOxuxvs4e4UXtVbY6LKVcYu5GkGCFltfeev1fzIvmL8JpLZ3yX4
         O9e65oDNwCBwdcPSzhhC0cnsFYzn0yDWi3+fcC8yp22Ryn5m50Ne6+V83zy421Q/2KU5
         DV6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751556; x=1798356356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        b=rlnVYemr3lPqRolBLEwl03xPI6Ucgf7M1Ge0MV8okE6107CqKy4SouOJr3nOuZMtlA
         7z2HM94AAaJurN5NU6hvJlVG9Js6b25er9uFCZ5njVjCgYke1PBGwPF8gMsm7dGzGNcv
         Lk/Z3Ub2tazZRxPSLEkO3mLl3w23UEKyVKSbDibw7I3OyTGbEI3LlqObyeyPn8jlhkBF
         /HZZButetUc6mNTQKyrPAG4o1pLQ+kgfVepvhqD1AoTi8ckpygwrjslUoK01dOnVtlxh
         s5gUTfeR3XtTPUm9CLvqVYgrYUykZp3xP+5a25JjLUdpVC0e9hERxWgDdMG6UFo5ieYa
         KsEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751556; x=1798356356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        b=Ol78eJc0xTawMUtjfKK0vox0SarTBkl37WrEIlGpB+vPujXMh/A9HW5jJhiy3TkKhy
         SXowRFLszRp2G7sns4KOEtZxRAkk7gX0kAOT7B7AH0BIKj09SRV8o22vDzzyp2MElTCd
         G7DDzcVD5CViIvxL3cUyVB27FxelFL2h/Z3ZYo1J05yhnX5BjeYtwadiYctMOim5P6K6
         UagQ7WlHo6coH98pw2kjA7Yi5HkzCYw4k1/x2dZmo7p01rCP1PGAwVgXhSbrD8X7OpYy
         Wg5JzzXsBh0odZg8vQ62GUzzV6Xn2BJDpjd8t5UL2tx7b8Q1cpXGQT+3vAFXwePiroYl
         Jz8g==
X-Forwarded-Encrypted: i=1; AL+hErGgZDL8o1VuVH8LNKVNdD7ylluFTnswDLBQu+rFrPfT/jhSVn8XsYpkk6yudcsDUXCJLl+aI0aLRMQd@vger.kernel.org
X-Gm-Message-State: AB4q+uEqp4AnheM2HrTtReiaIfVFhinazyOA54ubJk/zNOKQ5/6hR3ZO
	CD1EsvU+r1j0gTILh7XSj9oBMxa+wPWT0Fv8rzcTCuy3emgwLY0XjknM7a9XINqBnBP3C//HV0Y
	iISI5QSm0J0Nz0YkhoeQbXjAvDdakJ3M=
X-Gm-Gg: AZFdTZflpO18N+QuwGgQTD8vseM5WtMdinNQF5H6K4fBwiaVuYBla2QjrDcWu8eS3Ot
	o6T+fdwhvQNRDym2kVwX5d0db/bPHs084Ali+23V4CKaYYeT9kjJLJ7xZXCS1qstb3xgCBQtf5o
	7c4VenCTXTZNrGPatVAhm2RzHhmvEOVaaIpL7hyYv03y5y3qXS8D2RXLeiVrkRhHy+1IeglkC5U
	dqO4hHURY1JOCfQz2EtTuD2hL+e/eZt61C1Af++m6cfP5iUqtLHTw/NTsxq9qHmSTmL3A8C3YFA
	s6eadZxokknihhag0bMEax3/RUf1rVe+ankuAlfULwWv+9Dm4DCw5qUaaXJUqGXtxM3P3xPx4zb
	3QPaFoxVZDyUuT4UosdpDw0qKr7sM6xNo2ivHW4ZNdcZZ79aYRSr9SxfxObM=
X-Received: by 2002:a05:690c:e650:20b0:8b7:b6dd:f77d with SMTP id
 00721157ae682-8b8e327b133mr8283557b3.13.1797751556142; Sat, 19 Dec 2026
 23:25:56 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com> <179765572588.382735.10520326073756202851@kernel.org>
 <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
In-Reply-To: <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:44 +0800
X-Gm-Features: Aa3M54rhfMT0Fp1f0b7cOVLEg1UpA97dsocNYtuNvrRilESXCWEL6XuHc8gDveI
Message-ID: <CAAwbnpeMNGC8B67=j4xaMrDmHxn1b0s-ja_XRnFrZzh5shtqEQ@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: netdev-bot+sinfo@kernel.org
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wr=
ote:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
