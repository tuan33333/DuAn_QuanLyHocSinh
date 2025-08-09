<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<div class="max-w-[720px] mx-auto">
    <div class="block mb-4 mx-auto pb-2 max-w-[360px]"></div>

    <div class="relative flex flex-col w-full h-full text-slate-700 bg-white shadow-md rounded-xl bg-clip-border">
        <div class="relative mx-4 mt-4 overflow-hidden text-slate-700 bg-white rounded-none bg-clip-border">
            <div class="flex items-center justify-between">
                <div>
                    <h3 class="text-lg font-semibold text-slate-800">Danh sách điểm</h3>
                </div>
                <div class="flex flex-col gap-2 shrink-0 sm:flex-row">
                    <button
                        class="flex select-none items-center gap-2 rounded bg-slate-800 py-2.5 px-4 text-xs font-semibold text-white shadow-md shadow-slate-900/10 transition-all hover:shadow-lg hover:shadow-slate-900/20 focus:opacity-[0.85] focus:shadow-none active:opacity-[0.85] active:shadow-none disabled:pointer-events-none disabled:opacity-50 disabled:shadow-none"
                        type="button"
                    >
                         <i class="bx bx-user-plus text-md"></i>
                        Thêm điểm
                    </button>
                </div>
            </div>
        </div>
        <div class="p-0 overflow-scroll">
            <table class="w-full mt-4 text-left table-auto min-w-max">
                <thead>
                    <tr>
                        <th class="p-4 transition-colors cursor-pointer border-y border-slate-200 bg-slate-50 hover:bg-slate-100">
                            <p class="flex items-center justify-between gap-2 font-sans text-sm font-normal leading-none text-slate-500">Tên học viên <i class="bx bx-sort text-md"></i></p>
                        </th>
                        <th class="p-4 transition-colors cursor-pointer border-y border-slate-200 bg-slate-50 hover:bg-slate-100">
                            <p class="flex items-center justify-between gap-2 font-sans text-sm font-normal leading-none text-slate-500">Tên môn học <i class="bx bx-sort text-md"></i></p>
                        </th>
                        <th class="p-4 transition-colors cursor-pointer border-y border-slate-200 bg-slate-50 hover:bg-slate-100">
                            <p class="flex items-center justify-between gap-2 font-sans text-sm font-normal leading-none text-slate-500">Điểm <i class="bx bx-sort text-md"></i></p>
                        </th>
                        <th class="p-4 transition-colors cursor-pointer border-y border-slate-200 bg-slate-50 hover:bg-slate-100"></th>
                        <th class="p-4 transition-colors cursor-pointer border-y border-slate-200 bg-slate-50 hover:bg-slate-100">
                            <p class="flex items-center justify-between gap-2 font-sans text-sm font-normal leading-none text-slate-500"></p>
                        </th>
                    </tr>
                </thead>
                <tbody>
                <c:forEach var="grade" items="${grades}">
    <tr>
        <td class="p-4 border-b border-slate-200">
            <div class="flex items-center gap-3">
                <div class="flex flex-col">
                    <p id="gradeStudent-${grade.gradeId}" class="text-sm font-semibold text-slate-700">${grade.student}</p>
                </div>
            </div>
        </td>
        <td class="p-4 border-b border-slate-200">
            <div class="flex flex-col">
                <p id="gradeCourse-${grade.gradeId}" class="text-sm font-semibold text-slate-700">${grade.course}</p>
            </div>
        </td>
        <td class="p-4 border-b border-slate-200">
            <div class="w-max">
                <div class="relative grid items-center px-2 py-1 font-sans text-xs font-bold text-green-900 uppercase rounded-md select-none whitespace-nowrap bg-green-500/20">
                    <span id="gradeValue-${grade.gradeId}" class="">${grade.gradeValue}</span>
                </div>
            </div>
        </td>

        <td class="p-4 border-b border-slate-200">
            <button
                id="editGradeButton-${grade.gradeId}"
                class="relative h-10 max-h-[40px] w-10 max-w-[40px] select-none rounded-lg text-center align-middle font-sans text-xs font-medium uppercase text-slate-900 transition-all hover:bg-slate-900/10 active:bg-slate-900/20 disabled:pointer-events-none disabled:opacity-50 disabled:shadow-none"
                type="button"
                data-grade-id="${grade.gradeId}"
                data-grade-student="${grade.student}"
                data-grade-course="${grade.course}"
                data-grade-value="${grade.gradeValue}"
                onclick="setGradeData(this)"
            >
                <i class="bx bx-edit text-xl"></i>
            </button>
        </td>

        <td class="p-4 border-b border-slate-200">
            <button
                onclick="deleteGrade(${grade.gradeId})"
                class="relative h-10 max-h-[40px] w-10 max-w-[40px] select-none rounded-lg text-center align-middle font-sans text-xs font-medium uppercase text-slate-900 transition-all hover:bg-slate-900/10 active:bg-slate-900/20 disabled:pointer-events-none disabled:opacity-50 disabled:shadow-none"
                type="button"
            >
                <i class="bx bx-trash text-xl"></i>
            </button>
        </td>
    </tr>
</c:forEach>

                </tbody>
            </table>
        </div>
        <div class="flex items-center justify-between p-3">
            <p class="block text-sm text-slate-500">Page 1 of 10</p>
            <div class="flex gap-1">
                <button
                    class="rounded border border-slate-300 py-2.5 px-3 text-center text-xs font-semibold text-slate-600 transition-all hover:opacity-75 focus:ring focus:ring-slate-300 active:opacity-[0.85] disabled:pointer-events-none disabled:opacity-50 disabled:shadow-none"
                    type="button"
                >
                    Previous
                </button>
                <button
                    class="rounded border border-slate-300 py-2.5 px-3 text-center text-xs font-semibold text-slate-600 transition-all hover:opacity-75 focus:ring focus:ring-slate-300 active:opacity-[0.85] disabled:pointer-events-none disabled:opacity-50 disabled:shadow-none"
                    type="button"
                >
                    Next
                </button>
            </div>
        </div>
    </div>
</div>
