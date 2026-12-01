Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796165672;
	b=KU+RYYYEeViuj54TEeTCapwcxw655cinnkbf7AxNg92McTQMennNJgv3Dbv+n5zAWX98
	 10hAuwzgi/WYI2gBt47aXXUZ4DKYWbWLr90w5GfZfhND5Ojt9JpHRRsTYqEeBZBeCYveC
	 UPwLBMoHJi+I7FYeYBFFA4S2fC/n1SjvLmAFrDWSWzaFXRZJeJ4wpiQs6ShepuYgOuNPS
	 Zev48DN28WWLS3VrQQ5pKkZunmdOdcZ2cRxJ2hrAm7N929yJsJ/sVpYilwDXbN72dQ7xW
	 Af49YgTZLs5L12Z+NJEuxnC60XoqR5pGBVqzYwMBVSerkQVcTFKKy89jJ9R4m0Za4NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
	b=DRv1wVirrHfqGJsLIep+IxayAlhzuEGP+q/oXDmbyCxFIli/jFedRVDYTxkUjzH5zCQ5
	 OsY4MtjMaOMZZdHNUaUrQui/EkkNDYkDuKfMGyndE1ABnRWPP9WMnFsJ5F+AjHfwE2IHD
	 mw6p3zFTsUbkV/hjSPtKL+DDWTCq1YRNtDa+igzIlQgJ1/UDGm33qzvkCwOstcblB0tcG
	 +qRt+yKy2KUqS4pwDp2P8oYxLQL9OkW4isugcpCCpQAmRbxNaGNuNkuAogqHcb0ENc6Gf
	 yhpcTqIEpD8W8RwHEmekeH3YH7W/i1LL8qj3GQv8MAyI7IgY1vw4VtIup5xXIBDkuVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvCn4cOE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F43C606A331
	for <linux-sctp@vger.kernel.org>; Tue,  1 Dec 2026 22:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F43C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvCn4cOE
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so7881335a12.0
        for <linux-sctp@vger.kernel.org>; Tue, 01 Dec 2026 14:54:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796165670; cv=none;
        d=google.com; s=arc-20260327;
        b=PlM2lM8YS+p2QsthovEHkyuskNgG/LeALb8/+bkzGp3aqgOtqpLjDVFwEKxb+9OBdZ
         7uP43G4lSTzAWkYTfxjbJPgNrKAyZGTf8IvO8mMPOmm3/6NsS4H2nKr0mzAZf5SSiJxK
         JmXZekeUtIgB/0R9tb22DUtIRvF+xvEzftvaIJN8gO4Q048EjxOLHEEEfqLF+N3ufZYh
         td9VKEzpHSS37LHWV0MdblMsZdYvzqf2rSAuMzt5BAcH5/C254WFvekwfBByVvXFe/7e
         8wIfViCN9RihMYaYyQ8f/dppFsEVQI+dwgPPch+VsPYp1VVnhRphXErMXpLIwCTPraBb
         OTZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
        fh=2E2IS7S4vGvP3Dk1XnbXYVK5fLAUZty2QqfyXyxs5Is=;
        b=LWQ9wT5pqF+wLT+7wtosoxGAZ6rrSKH7w5OjfIrm7bn2yzSn3a5hcJKWfcNlETJYUP
         b8fwvPtWsTBJg7YDFB+f45repxD7r6NsbEzG75rtHvWr5ElcTgu4iLU8lHcifx0slJhy
         m2UMceH1yl9o7GATyb+d7G3Wx0XatZh6/QBpJVrIgQShEQTcKbDYAbeg/SJLbCBBW9dt
         cwihrT8vhoKvRXpRGSdAt2JYMuwYhYNb2T6mPBTO8EQZMyD8q/EKl6DIrRFXzNcs1JVA
         GGPdRxYMVVodXHrViNBBcJY8qlqs8/5qQFoC3JGiaJ7qf6QsvzXqcNc4xULpZfNffwP6
         L0mA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165670; x=1796770470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
        b=BvCn4cOEU2PdljOY4NcMI4Z/PNSJeG+AGV7d2PYyEt6YLtwg0j/j1eywhNkO7Nmgeu
         /EtysVxiqpK1kZ7Wup3OL8t3yxr084vZ4iwnPzXuLdGUoDIza8cmn1mWUYwNpU5pNqSj
         zt81xqHIUSzgqpLdIP1Fu5/B1eU8EB0dQWO8AsH3Pwm/j1+Cao2hT7x7zdbn8pgM3ALV
         WXux8tnv9wt/c0j6kyMZ7Bu35KczbNtVsjJBLEZBGSAyVRhiiRQmSiTyz2pQ6uhlHRPB
         IevRVy2874ykVi58FpDZrB/6ErZnAJkJM4QqWo5Nx//g+RJtrjUyOa8Gx8AySNhAIcoG
         Mj/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165670; x=1796770470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
        b=0WF4tqdoZqNn6KFXypqLQf2HJQZX9WNe/qvyPhAHliIroKgoU+b754qB9p+VOFM4Wl
         o8xmsEZVjXXsf818bZ2ZXgwAS30e8Lao/Yofi2Xu9FrU7bvfpZ+KtfpWI8apqoDvD6z9
         gtJCNc8kZpv6QwZ3mbHi90Ww6bf4M6N2fWFZhBKDlEI499fAIoyVyxO6stfE1iHx+A/W
         dNWbzEx6OuEClHATmVor8xxXZBAC4pk8HUrHPSmhETgFRbAgwmbpF8dug/o19hyKwJMW
         4ZlsqMh/09OfLOGvVv1LGUa5o6GEZs4ZMYgOOsCN7OhtelD+YcnPJ5oG96SOYNJ+CIlr
         BcQA==
X-Forwarded-Encrypted: i=1; AL+hErHchATcScgzBoLZDuBg66mWX3673VyKO51vst4IVswBIyfWAwvSf8PWz0AJqeLPqrBTvZ4Y15h+Ccc5@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ibnst2I7PHgiR13Kqqe79YoqLz0Md4btzz6+wiLw4IIkUZuc9
	f8tRJo3vkQZgxgGIEMX53LX9Rh3aUicDB2N1Ot+EQ7YzmOr68Q4kgbkbkEceA77Ajzm3xe3hjc+
	Ms1+UgqqcSCdYZjyUU4vFnPWMiCweoWU=
X-Gm-Gg: AZFdTZct845YaraZn/4+BgJip0lCoePc7T12jpgA7vRVI6jfsocauDMkkbQg3L2giAn
	/t7kZ/vWPjjjCOxQpq70+vHyRmae1i6mAhVCH9WxgynZExcRDuHYbirF0xA3i736vjmpKHKDqqL
	oFVw8u5nOAGi3V87rZWQVAR2JMZfMNHuvjnRfwWdx+qcB4ZAgVYBVqmc5Vvk1EHtjWiVe1T+S3G
	CL0wsFbJFYF1OW9roByyokjPrykJQvFXUJnk+p/eilXrAHsYkV5gOV+AuF+zQrhKRXpXMuQKP5D
	5/HwQ7CaxapoSfWiw8RZmdXor8NoUDMv2iHR/fRCCSe5VagLooHetm9adPmbmyhgqa1grjOSxPR
	lPSsJu2j7qfEryl+a3MQKE+L942biz3JjUXzznVckdgJeYO/jL0ASEuTn1M9/ULg2Z9vhBOTrit
	uKzIhSlizq/zJsRcM+k3rzGSZthQNkVu6Oauhmc+jSbT7xGEgOWMe8xMY2
X-Received: by 2002:a05:6a21:39b:b0:3dd:a195:fa25 with SMTP id
 adf61e73a8af0-4014ca44b53mr35590662637.74.1796165670629; Tue, 01 Dec 2026
 14:54:30 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179606760834.392646.8338794156534192538@gmail.com>
In-Reply-To: <179606760834.392646.8338794156534192538@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 1 Dec 2026 17:54:19 -0500
X-Gm-Features: Aa3M54pwlLsF4SuCVKnA6aMVCewoCSCBCddnK83tosBftn9Y9Csa641d5BaGJDU
Message-ID: <CADvbK_fZu4_q0bTWVp+qYGWO0F4+gFsOnvfp4dzoFnG3o_2=iQ@mail.gmail.com>
Subject: Re: [PATCH net v5] sctp: fail the association when the INIT-ACK
 cannot be processed
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Jun Yang <junvyyang@tencent.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:45=E2=80=AFPM Kyuwon Cho <kyuwoncho18@gmail.com> =
wrote:
>
> sctp_sf_do_5_1C_ack() queues SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKEY.
> If either fails, sctp_cmd_interpreter() stops there, but the association
> stays: with the peer marked AUTH capable and asoc->shkey still NULL, a
> chunk that the peer wants authenticated, such as the ABORT built by
> close() with SO_LINGER {1, 0}, takes a reference on the NULL key:
>
>   BUG: KASAN: null-ptr-deref in sctp_auth_shkey_hold (net/sctp/auth.c:113=
)
>   Write of size 4 at addr 0000000000000018
>   Call Trace:
>    sctp_auth_shkey_hold (net/sctp/auth.c:113)
>    sctp_control_set_owner_w (net/sctp/sm_make_chunk.c:112)
>    sctp_make_abort_user (net/sctp/sm_make_chunk.c:1016)
>    sctp_close (net/sctp/socket.c:1564)
>
> Process the INIT-ACK and set up the association key directly in
> sctp_sf_do_5_1C_ack(), and abort the association with
> sctp_stop_t1_and_abort() if either step fails, as is done when the
> INIT-ACK fails verification. This also aborts when sctp_process_init()
> rejects a peer that is ASCONF capable but not AUTH capable, which used
> to drop the INIT-ACK and leave T1-init to expire. SCTP_CMD_PEER_INIT
> and SCTP_CMD_ASSOC_SHKEY have no other users, so remove them.
>
> Fixes: 1b1e0bc99474 ("sctp: add refcnt support for sh_key")
> Suggested-by: Xin Long <lucien.xin@gmail.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Acked-by: Xin Long <lucien.xin@gmail.com>
